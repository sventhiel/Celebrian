import adapter from '@sveltejs/adapter-static';
import { sveltekit } from '@sveltejs/kit/vite';
import { defineConfig } from 'vite';

export default defineConfig({
	plugins: [
		sveltekit({
			adapter: adapter({
				// default options are shown. On some platforms
				// these options are set automatically — see below
				pages: 'build',
				assets: 'build',
				fallback: undefined,
				precompress: false,
				strict: true
			})
		})
	],
	path: {
		// Setze den Basis-Pfad für die Anwendung
		base: '/JenaExperiment'
	},
	server: {
		fs: {
			// Erlaube Zugriff auf das übergeordnete Verzeichnis
			// (wichtig, wenn images.json im Projekt-Root liegt)
			allow: ['..', 'images.json', 'images', 'lib', 'originals']
		}
	}
});