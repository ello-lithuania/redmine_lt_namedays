# Lithuanian name days for Redmine

A *My page* block that shows whose name day (*vardadienis*) it is today, tomorrow and the day after, and which of your colleagues in Redmine celebrate.

- all 366 days, no internet connection needed at run time
- colleagues are matched by the first word of their first name and link to their profile; only active users visible to you are listed
- "today" follows the time zone in the user's Redmine profile
- English and Lithuanian, no migrations, no extra gems

Tests run on Redmine 5.1, 6.0 and 6.1.

## Install

```sh
cd /path/to/redmine/plugins
git clone https://github.com/ello-lithuania/redmine_lt_namedays.git
```

Restart Redmine. Each user can then open *My page* and add the **Lithuanian name days** block.

## Uninstall

Remove `plugins/redmine_lt_namedays` and restart.

## Author

Made for the Lithuanian gift shop [dovanasuvardu.lt](https://dovanasuvardu.lt/), written with the help of AI (Claude).

## License

Code: MIT. Name day data in `config/namedays.yml`: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
