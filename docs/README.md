# Documentation

The documentation of this repository, for the people and the coding agents who work on it: the rules and standards it follows, and the services connected to it.

## Rules and standards

> [!WARNING]
> The files in [`./standards`](./standards/) and [`./rules`](./rules/) are generated from [rede](https://github.com/famiglio/rede). Do not edit them by hand: update them from rede instead, or your changes will be lost.

- [Rules](./rules/README.md): The rede rules that agents follow in this project.
- [Standards](./standards/README.md): The rede standards that this project follows.

## Architecture decisions

- [Decisions](./adr/): the hard-to-reverse choices of this project, as numbered MADR files.

## Integrations

The services connected to the repository as GitHub apps, with their configuration and their command-line tools.

- [CodeRabbit](./integrations/coderabbit.md): How CodeRabbit reviews pull requests, and how to install and sign in to its CLI.
- [Renovate](./integrations/renovate.md): How Renovate updates the dependencies, how to open its dashboard, and how to check its configuration with its CLI.
