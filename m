Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD5CE606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ/EMhyn
Received: by kanga.kvack.org (Postfix)
	id E68116B05B6; Wed,  9 Dec 2026 10:22:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E17D16B05B7; Wed,  9 Dec 2026 10:22:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2D736B05B8; Wed,  9 Dec 2026 10:22:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 57CD46B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:22:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DA2CD8044D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:22:27 +0000 (UTC)
X-FDA: 85524811134.09.A087C2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2FB61100004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:22:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hJ/EMhyn";
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796829746;
	b=cHH3ZYiTpnjVHvWLcORD4kcQ+t8TkZIBYz6ZCAFIwXVs2wzIa8rLfzCCKmtpqeavBNHL4T
	/mkwGcKhGpvGEbLmuTeztWZZf2sasCEHXodOrGgPi8LyHxhQ43Ti/V0v2BOgsT9GCN5Xvi
	ZCqFIflFxwLWIuzLV7c59PVVTcrA9pc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796829746;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wNAbelktbF/qfd60dMUwb7MOrFoPfOe7UYUF1z/8gSY=;
	b=VmGxmwYSZY8OOz/SW4/xOnQm04xw+BO8R/R5JKBcVCWQxJG2C2FX3nsbQvjKoudBA0MO1d
	1dtjOY5AL6DkL9Wf7Lms1LaURFl+FY2qIRhLpuPh1W5bDI9Yllbv4R5Kx+VeDebm3vksML
	nUf2yomiYnO6aD5Z/wtAsdgTmXKfl7Y=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hJ/EMhyn";
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65E80403A4;
	Wed,  9 Dec 2026 15:22:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E481F0092B;
	Wed,  9 Dec 2026 15:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829745;
	bh=wNAbelktbF/qfd60dMUwb7MOrFoPfOe7UYUF1z/8gSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hJ/EMhynR5o5CBfr9rE8xmHQUWBK5DxkM4iF6UD22j1Fc6l4Uj2Yu2uPsNXCHXesD
	 Wx/90zNxYPHdEq33UUpUb0aWU9OOXvT214dtF50U/0npe0OFyLP0g2zvmcXGmaksVX
	 UkOZ5iSnwYlsCd3LmVdOQzkF8WHCTOM9PuC8WI4ZC5YxWzZB41WZNcBdbHhxsxLUDp
	 BcthEAksvjjw55StJBd5P6YtKgMhMg2PvTAadkTt0B8hZ4o5PLvzJVVKdanFGv96h8
	 j8U1zUc+C1PN3MOtsoipXX6zB5lHp8DTQdTuHefswq7geiS0rxadSOFj/DaVqaVJxD
	 dDLK3INo3KOsQ==
Message-ID: <sashiko-outbox-259034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 17/26] selinux: detach the controlling terminal
 without exec_update_lock held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:22:21 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 2FB61100004
X-Rspamd-Server: rspam03
X-Stat-Signature: bmzh3hz6rzznfzfygara4safbpia35ic
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796829746-985577
X-HE-Meta: U2FsdGVkX18eRccHyiZwA3fCOFJ7sjzQY004aVXw+xYK5pltN07GcwY2leLQUypSEyu2132DmoKgchIFSx5GILDRogoJBZODB7TNdXLZ9Ob3923OmD1Bz+hYq68QHOPIdA7ttz5B9AeHz4oDZkcqI4NajDLy0IxLtXP4LagSe+VDxGLFqVP6NL7z2Ig6pcjvcM3T+KrYEGoNOQ8ODvDK8pTtMiOBe7KcEr0wDInA+MgvCYUhRSIY/Dvq3Mq9qKUsnIg21bFibByHPuR9ykIZdDcHLq9pGjr6ifT+PUE8clDxifAXVTrI8eazIn8tKnq4oehIGlm2AhB1s7ALwcRPpwjOBDJIOUT8hVxc8eNnqRngtIGNwG5dbdgCzvVAIf/tJF9GU3Il25fzorfTpcoX9RvutHDdPnrTbjy1fBljDQQpAzwWcQKcB4OKyf5eaY1HQqec0cnBr+yX8ZaPJrpB0O7P+IxMlOGBw6uHyUWcTshWnBPrjXTjz7NxfSBO7gobzvDvuS8lq/FL/As6hhDM9/ckYnPhalWJNaVIjgJnkI/7c9w3j/kCZpdnJfb1UDAI5uPvmyYyH9Pcopf9I1mU041jHklqD+bLLRooo3UHmdP/vQcX3EPPWTQ4ZhvL2wrn8+Xh/PoqCDsQOakaaAa7YV6S7LVU2zgvzJ5OvsG7OsH2RpsxFEcKmv7R9adyW6tXgV2YIsdY79ADvHC7VpHASjBfDN89xlUXvHTKzJG8GKOMYKf9nWJ6d4axGMHV//p0447DPk0L3PnN9v6oOfDSh/VkJygQtO2GQH5ck2kTQpi6cxx1kEg9N6RF0e4B48GX4ir7xQDtnkqTi6ujqfBBGfzmCQ0HSK1Wa164mscLRR/GOIkKjZuQVgM0CDX+kqXUq8FXGV6tU4e0Ea93SUbNKcpnS2tfmd6a1etz7j0DfDdhSm7tCSw6ZyRtDt1TgUpDQzsCQvNWRibkLCRC1t5
 M7SJQxjy
 kEEUPNprAU67dUwwm8R/Uvc/TFQPzrWAue+UD8nlEvHTlJSbyKAbcowxnzutlIJmw/x6Qxkdx07WCC3m+nsG7YMeLF6/aDYZUSyf6PnlqTOeKoh7gzKDeZ2UPE7YL3NG/xv+v3OQrUy/5NYUKiC6mMy+3YoTpHqjBYKBLcs0S7zzrhZddKg56J7AO9/JQi51LKJ7meiXBtlr2OzhCM3/ATE5ZOtjKVzI7/zzC5W+NmF74BJiXbO1woRXYK2M8psmxFWJy4ZzgtTBHSHx8ctoKX+gknxSpo3gpZ5J34VtCGtSzaGttRLhNsbYMxHFnw3mGIOhY5HmvGtdw0fDBvbcztY7ZkUi/xb4qoq9OQAllbSMD/HLJaqulZbOM12ITjjsA1AQdFjOdwYyNffvHFQDn1xjSyi4mB0S7mzFqcrnJcAgVufacFa58lx6MQ/EWu6Qt29CgReajbwODxdZ3yj0mmZ6pmm8FYSEhWHFw2fuF5eHYxMINqVqbAVhuvLiqTVYsSyh5pV9r8VgdxleDeTp665zpznrx3NXatr3yH6v2pM9dRudDL1X+llI5JDSt8VHCjiHyambr7PnBKx1kV6WDIjhfO1kmXu6fekI+3U9iGx7eaJqE38nyivP32Sjajff6C3dm1scr/d2z/PBy/Db7hZQ9VJ8XPLkWaPGKYrjULQVCZf9jycHPmnp0iIVVkFgtJ3QyilqIwGOfuZOu+IsmPqsPBBHeXQeUMY11gWh0c4170CIvVI++hLxa20gkpRO8Ft3VwfkHGK6WYoaODRHMNVE2MpI34NEOtwDkfAAwnLy38Pv9b8GujvMALm4l/qazB+Yx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] selinux: no_tty_detach() runs after PROCESS__SIGINH signal
  flush
--

commit e968b5b13ac9134836988b0861b69d912665dcc3
Author: Christian Brauner <brauner@kernel.org>

selinux: detach the controlling terminal without exec_update_lock held

This commit splits controlling terminal teardown during SELinux SID
transitions across selinux_bprm_committing_creds() and
selinux_bprm_committed_creds(), calling no_tty_hangup() while
exec_update_lock is held and deferring no_tty_detach() until after it is
dropped.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 77af01716d515..e820695b6684d 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c

[ ... ]

> @@ -2644,6 +2650,10 @@ static void selinux_bprm_committed_creds(const str=
uct linux_binprm *bprm)
>  	read_lock(&tasklist_lock);
>  	__wake_up_parent(current, unrcu_pointer(current->real_parent));
>  	read_unlock(&tasklist_lock);
> +
> +	/* exec_update_lock isn't held anymore so this may take tty_lock(). */
> +	if (bprm->tty_detach)
> +		no_tty_detach();
>  }
> =20
>  /* superblock security operations */

[Severity: High]
Can calling no_tty_detach() at the end of selinux_bprm_committed_creds()
allow an unauthorized controlling tty to deliver signals that survive the
PROCESS__SIGINH flush?

Before this commit, no_tty() cleared tty->ctrl.session and tty->ctrl.pgrp
before selinux_bprm_committed_creds() ran.  Now, when PROCESS__SIGINH is
denied, signals are flushed, reset to SIG_DFL, and unblocked while the
tty is still attached:

CPU0 (execing session leader)     CPU1 (PTY master)
selinux_bprm_committed_creds()
  avc_has_perm(..., PROCESS__SIGINH) -> denied
  flush_sigqueue() / flush_signal_handlers()
  sigemptyset(&current->blocked)
  no_tty_detach()
    ctty_detach()
      tty_lock(tty)  /* may sleep */
                                  ioctl(TIOCSIG)
                                    pty_signal()
                                      tty_get_pgrp(tty->link)
                                      kill_pgrp(pgrp, sig, 1)
                                        <-- SEND_SIG_PRIV bypasses checks
      tty->ctrl.session =3D NULL
      tty->ctrl.pgrp =3D NULL

Because pty_signal() sends the signal with SEND_SIG_PRIV,
check_kill_permission() bypasses DAC and selinux_task_kill() checks via
!si_fromuser(info).  An unprivileged PTY master holder can widen this
window by contending on tty_lock() to terminate or stop the new process.

Calling no_tty_detach() at the start of selinux_bprm_committed_creds()
(after the sid =3D=3D osid check), before the PROCESS__SIGINH flush, would
still run without exec_update_lock held while detaching the tty before
signals are flushed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D17

