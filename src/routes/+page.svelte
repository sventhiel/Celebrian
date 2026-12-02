<script>
    import { onMount } from "svelte";

    let imagesList;
    let index;

    onMount(async () => {
        const res = await fetch("images.json");
        const data = await res.json();
        imagesList = await data["images"];
        index = imagesList.length - 1;
    });

    async function fetchImage(index) {
        const response = await fetch(`images/${imagesList[index]}`);

        if (response.ok) {
            return await response.blob();
        }

        throw new Error("Something went wrong.");
    }
</script>

<div id="gallery">
{#if index >= 0}
        {#await fetchImage(index)}
            <div id="spinner">... loading ...</div>
        {:then data}
            <img src={URL.createObjectURL(data)} alt="" />
        {:catch error}
            <div id="spinner">An error occurred. Could not load image.</div>
        {/await}

    <div id="buttons">
        <div id="buttons-left">
            <button on:click={() => (index = 0)} disabled={index === 0}
                >First</button
            >
            <button on:click={() => index--} disabled={index === 0}>Prev</button
            >
        </div>

        <div id="date">
            <span>{imagesList[index].split(".")[0]}</span>
        </div>

        <div id="buttons-right">
            <button
                on:click={() => index++}
                disabled={index === imagesList.length - 1}>Next</button
            >
            <button
                on:click={() => (index = imagesList.length - 1)}
                disabled={index === imagesList.length - 1}>Last</button
            >
        </div>
    </div>
{:else}
    ...loading...
{/if}
</div>

<style>
    #gallery img {
      max-width: 80vw;
      max-height: 80vh;
      display: block;
      border-radius: 8px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    #xyz {
        display: contents;
    }

    #spinner {
        text-align: center;
    }

    #buttons {
      display: flex;
      justify-content: center;
      gap: 10px;
      margin-top: 15px;
      width: inherit;
    }

    #buttons-left{
        text-align: left
    }

    #buttons-right{
        text-align: right;
    }

    #gallery {
      display: flex;
      flex-direction: column;
      align-items: center;
      margin: 20px auto;
      max-width: 100%;
      text-align: center;
    }
</style>
