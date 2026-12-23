<!-- markdownlint-disable MD033 MD041 -->

<div align="center">

<img src="https://raw.githubusercontent.com/host39/.github/main/docs/brand/logo/svg/host39-icon.svg" width="88" height="88" alt="" />

# Host39

[![Status](https://img.shields.io/badge/status-WIP-E07A5F?labelColor=23303A)](https://github.com/host39)
[![Self-hosted](https://img.shields.io/badge/self--hosted-first-6FA287?labelColor=23303A)](https://github.com/host39)

Self-hostable tools and hard-won homelab knowledge

**New to homelabbing, or years in and tired of cloud subscriptions? There is something here for you.**

</div>

---

<h2 align="center">How It Fits Together</h2>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/host39/.github/main/docs/diagram/repositories-dark.svg" />
    <img src="https://raw.githubusercontent.com/host39/.github/main/docs/diagram/repositories-light.svg" width="1000" alt="Map of the Host39 repositories. Infraflow, at the top, is planned to deploy the self-hosted apps and Headquarter. ZTNET is the private way in, and Headquarter watches the apps. Copilot asks the apps, ZTNET and Headquarter over MCP. RSAuth is built into every app. The same relationships are listed below the map." />
  </picture>
</p>

Every app runs on its own. The server apps each need Docker and their own PostgreSQL database, and no app needs another one. Solid arrows work today, dashed arrows are planned or wait for a release.

- **Infraflow** is the starting point for a whole homelab. It is planned to deploy the Host39 apps. Today its example application is Nextcloud, so install the apps with their own guides.
- **ZTNET** gives your devices a private way in to the homelab. It is optional, as any network that reaches your server works.
- **Headquarter** watches the devices, containers and apps, and never has to be there for them to work. ZTNET can add the Headquarter agent to a device in the same setup, once Headquarter has its first release.
- **Taskies, Milestones and Habits** can link tasks, plans and habits with each other. The links are off until you turn them on, and need accounts without end-to-end encryption.
- **Copilot** can use any app with an MCP server, marked with a dot on the map, and so can other AI assistants.
- **[RSAuth](https://github.com/atb00ker/rsauth)** is the sign-in and encryption library inside every app, Headquarter and SSHable. It is part of them, so there is nothing extra to install.

<h2 align="center">Self-Hosted Apps</h2>

<table align="center">
  <tr><th width="150">Repository</th><th width="440">What it is</th><th width="150">Start here</th></tr>
  <tr><td><a href="https://github.com/host39/taskies"><b>Taskies</b></a></td><td>To-do list for the web, Linux and Android. Works offline, and syncs through your own server when you want.</td><td><a href="https://github.com/host39/taskies/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/milestones"><b>Milestones</b></a></td><td>Planning for long-term projects, with goals, tasks, and table, board and roadmap views.</td><td><a href="https://github.com/host39/milestones/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/habits"><b>Habits</b></a></td><td>Habit tracker for daily routines, chosen weekdays and flexible weekly goals.</td><td><a href="https://github.com/host39/habits/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/copilot"><b>Copilot</b></a></td><td>One chat app for the AI models you pay for or run yourself, with projects, files, tools and schedules.</td><td><a href="https://github.com/host39/copilot/blob/main/docs/SELF-HOSTING.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/rolodex"><b>Rolodex</b></a></td><td>Contacts you own, encrypted so that not even your server can read them.</td><td><a href="https://github.com/host39/rolodex/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/fairshare"><b>Fairshare</b></a></td><td>Split bills with friends, flatmates and trips. Works on one device, or on a server for the whole group.</td><td><a href="https://github.com/host39/fairshare/blob/main/docs/HOSTING.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/networthdb"><b>NetworthDB</b></a></td><td>One place for bank accounts, statements and other personal finances.</td><td><a href="https://github.com/host39/networthdb/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/homebeats"><b>Homebeats</b></a></td><td>Streams your own music library from your server.</td><td><a href="https://github.com/host39/homebeats/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/morpheus"><b>Morpheus</b></a></td><td>Sleep tracking with the Android phone you already have. The server is optional.</td><td><a href="https://github.com/host39/morpheus/blob/main/docs/server.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/chisel"><b>Chisel</b></a></td><td>Shows how your home could look, from a floor plan, before you spend money on the interior.</td><td><a href="https://github.com/host39/chisel/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/fileso"><b>Fileso</b></a></td><td>Opens the folders you choose on your home server to your other devices, and resumes large transfers.</td><td><a href="https://github.com/host39/fileso/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/inkspace"><b>Inkspace</b></a></td><td>Finds, opens and edits office documents on your server, in Nextcloud or in OxiCloud. Needs a document server such as Euro-Office for editing.</td><td><a href="https://github.com/host39/inkspace/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/neighborhood"><b>Neighborhood</b></a></td><td>Runs a housing community: bills, amenities, help desk, gate passes and neighbors. An alternative to MyGate.</td><td><a href="https://github.com/host39/neighborhood/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
</table>

<h2 align="center">Running the Homelab</h2>

<table align="center">
  <tr><th width="150">Repository</th><th width="440">What it is</th><th width="150">Start here</th></tr>
  <tr><td><a href="https://github.com/host39/infraflow"><b>Infraflow</b></a></td><td>Turns an empty Debian server into a private homelab from a few text files. Today it sets up the system, firewall, Tailscale, Docker, nginx and Nextcloud.</td><td><a href="https://github.com/host39/infraflow/blob/main/docs/GETTING-STARTED.md">Getting started</a></td></tr>
  <tr><td><a href="https://github.com/host39/ztnet"><b>ZTNET</b></a></td><td>The private network between your phones, computers and routers. A thin layer over the official Tailscale clients, for hosted Tailscale or your own Headscale.</td><td><a href="https://github.com/host39/ztnet/blob/main/docs/linux.md">Linux guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/headquarter"><b>Headquarter</b></a></td><td>The control room of the homelab: one page for your apps, with the health and logs of every device.</td><td><a href="https://github.com/host39/headquarter/blob/main/docs/deployment-container.md">Server guide</a></td></tr>
  <tr><td><a href="https://github.com/host39/sshable"><b>SSHable</b></a></td><td>Remembers how to sign in to every machine and keeps SSH connections open. Runs on your Linux computer, with no server.</td><td><a href="https://github.com/host39/sshable/blob/main/docs/dev.md">Build it</a></td></tr>
</table>

<h2 align="center">Knowledge</h2>

<table align="center">
  <tr><th width="150">Repository</th><th width="440">What it is</th><th width="150">Start here</th></tr>
  <tr><td><a href="https://github.com/host39/wikilab"><b>Wikilab</b></a></td><td>A getting-started guide to homelabs for beginners. Planned, with nothing to read yet.</td><td><a href="https://github.com/host39/wikilab#readme">Plan</a></td></tr>
</table>

---

<p align="center">
  <sub>Most projects here are early and have no stable release yet. Expect rough edges, and expect things to get better.</sub><br>
  <sub>Each repository states its own license. The Host39 name and logo are covered by the <a href="https://github.com/host39/.github/blob/main/TRADEMARKS.md">brand policy</a>.</sub>
</p>
