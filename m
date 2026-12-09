Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4ADA606A684
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyBgWTrX
Received: by kanga.kvack.org (Postfix)
	id 804E96B05B8; Wed,  9 Dec 2026 10:24:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DD0C6B05B9; Wed,  9 Dec 2026 10:24:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 719AF6B05BA; Wed,  9 Dec 2026 10:24:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D3AE6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:24:59 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CAD7C140317
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:24:53 +0000 (UTC)
X-FDA: 85524817266.19.CDE7CFF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 22649A000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:24:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DyBgWTrX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796829892;
	b=TckqxoSQPa3ABghPJ7nSLGpUKybMmAfwwk9d/av6Zz+NQj2BIufqKay0r39GnVYpwG00zj
	i0WNPCBKHzUZANAjoHV533p4DfumK9UkY7roA0aQDphaebqjAXi2CkhzN++66PXoyb+r1K
	7VWv67+M45F5GMkXkhoRuvEZ/HfzksQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796829892;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7GVLvuR1MdpEGJdYCCRHEZKIA2QOL5cwh4EvGM6CIug=;
	b=ZeWqIY93piEP4idVe528pe5co1hC3BZ9ZjH2zuM6yRdzEgYTpMEe56ShFgoisjrkBmC9uk
	s2VaJCdRdgeVzPTQzbTfmt9O8DF2rIUlobOgkeGkEi5Fd+IZI8mKsmzXlp9ji0qAk/ljw2
	qUG3fCH1bqRwELHeX8wgrwQMz72L1/Q=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DyBgWTrX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4A43605E2;
	Wed,  9 Dec 2026 15:24:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34921F0092B;
	Wed,  9 Dec 2026 15:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829891;
	bh=7GVLvuR1MdpEGJdYCCRHEZKIA2QOL5cwh4EvGM6CIug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DyBgWTrXugZ4zrMtrXxu2cDKsVppL8e0g3xWnJJ0T9NBpFiXjoq9FlddyVbhdrmr8
	 wbjS2VNQvdBXgsnwHFh5CVcI3ei41v5/3leye8/TF++VH5ClzhtuREj45EUrfjdAFc
	 JPCgC7dqFwb1A5P6AL3HnZ0lOAapjRpjRfu89lCIdupTaweHByG63W1zcSHEROx94/
	 1L1HBLwlvQe8A7H0ts29NEEirCjyNv5xU4xikEHmPogcbUbuKKmxwFNiGQeYnj/XGE
	 DG1UM+4SvJ4zIoaDUQ0G5u5ZRW84qYSysxLfW7v/H2J2T/jwHm49O0piIPH2y/PW6s
	 nmO3TwhelNFXA==
Message-ID: <sashiko-outbox-259038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 12/26] selinux: revalidate inherited files before
 taking exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:24:50 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 22649A000E
X-Stat-Signature: kyo8fqzbicp7puquswtuigp1zxq9rsa9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796829891-366561
X-HE-Meta: U2FsdGVkX18vkGQLac19pS4n4J4jL7wus0XJtJg53W0+C5gp/oNZGP9xiiDIw8/W9l8Z2thzK6E47yPPKPHAxGgSx3QL78lpbZXzu/2Ql6/c1kAVQwnBkI27EqG1N8mUiuvFTI2X9hRmQo3dNn1e2p46dtLqasSJMHR4XicuxtDklW9D49aUaz/X5WFydieKsUdMCAbLEUFLGMbPgbv4HbTi1nEEDUqIDOMnxMIDipEBiF70K9Li5txKpITT8PdHQKB35lWwZb5UIWygygaYxmIyel4Ii82NJH2JhEotbIZXROvU1amm6it4RBWLDOyxSiCfX1s/ImZUOvPFNzUfFbJh5tVbkpTbAokxsPAI5wsFeXxswAq1ER6XSh0CFbbCS4dJkmvWIjiZP9FSq372E16cCoR6pCgY0t1ExeLKrNRxHoxajntPC0J6eY1MdDiZhMCJtu1Au6OZcVeekTFgLctEx6ToYJn1FzobCqp8QMLBNFv0CFNOSQLfWKkmI6SO5dgIiqj2/NrYVOZdu9OBXDkzlg/C7IyUSnzlWxWl+MVoJR2I527ij2+WQzlpSHpn/53NW812vFaZgZhES9r795sUxacnVkc7zvLBo5hkNhcgrryiSJPk6Kd9rHg+ieJqyZfYpgWWHwwKOR0eZaOJbagw079hqbBr7WGEoFsSianL3NAbV197XMB9E32FWxF5FetgrZGhNLetAl+nLyLnbfBOKqynr49l7c7xFzqRtuxGz/L9W8aM6WzhHPs0l8gigmGc7x/Me8UwKouEvWwX6tQO09LmmyhKiXj5zparVWv7L3oUShKxT16nnf7tfx0ePHOb6QXAatuxXRhqtu5kb8VmyOqM0wR9k7diErDXWyWX2u7lOoT7Fo1SxOy3I/BOPfT/WRlPoXESBb1eojokLKHxrRMnhmb+sitM1Gj9AxB4uzvdUJSinHgvtdpdDZ3a7vMS2MedjDixpcPd57E
 L5dEhJWX
 NVId8jbVHKvm76I8U2E7e6NzY8/ln69npPPwyrrNHgmkuPJYjZwFcTir4S5pJ9QmP56b7sxXbdZDo8WIme9W6dXuAqKaPrVGtxKrf72R3zWitY4fdqLRIqh7y0Mc1vqfvhFj6b3wq5unolLGdYg5GHyq18YjM5v76o1oxYz9VRt7r7YYWs2po1C5ytR2VLnrXYw2LA8dlprs5ySt0uBRC17WG/s6ZzPrh1frpGQuPLnn+XIgvKlJYvwoM1X4u7NRaZBlfROTH+KGsZNd9U0xFkjXzYJfLJTEBRfwlbiSFBWsfpcR1b3XsIs/2KF4S8KfqxxncKBYBExP4kI2e0dReIFJ/c//FC1snIq116iGpqYflbDpJoxmI1ahjnsiGGSVKlrNwdqtet10Pl5IvvYaq3Ds+/JWijmxjCx5GMQ4PCdSKxuQ0ivM7BhxVYvB917BtLlOygmA2OouWuGV/cGf39AKpNL1al2n44SwowpxAEDXPWJZpidxqmVGihJmWktKY2DWlJBncbsz811rifrGMbtxhCKwD1BwtnYSnOoi4lIbLJkli0mYKYFVhJaNpV18WlHdduiRNP4CNaYyflehh+dbawgOWn+8mG91dPjLi9N6C3Tv8RcFHrjTBQXFhOqU5I5JAbQFys0jg1BF8ywBOpZknvKGTEH4xWDdsUfJs4YZMyq6cpt3UCGtISKOrvb7t1cSpe85D9qP38IKaSsHhf0Uh1CbLON1+dm7uta/ifp4BiGdg7XUKh/WCWdylFAg/zcZ+IirDWWKVwwWty+/g5MMTaeGz+YqZfs6nZpg7uV+EoZSI2aPOptZybD7XFq5a+o4SJz+7mtikEqbEO9yWe3gBbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] selinux: closing PTY fds before flush_unauthorized_tty()
  bypasses tty check
--

commit 3b99026933a32d249318b3593ebafa4107c2325d
Author: Christian Brauner <brauner@kernel.org>

selinux: revalidate inherited files before taking exec_update_lock

This commit splits controlling-tty revalidation out of
flush_unauthorized_files() and moves inherited file revalidation into the
new bprm_revalidate_files hook so files are closed before exec_update_lock
is acquired.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index ebad9760038b8..5c964602b110f 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c

[ ... ]

> @@ -2531,6 +2537,20 @@ static inline void flush_unauthorized_files(const =
struct cred *cred,
>  		fput(devnull);
>  }
> =20
> +/*
> + * Close files for which the new task SID is not authorized. Called befo=
re
> + * exec_update_lock is taken as closing files may block in the filesyste=
m.
> + */
> +static void selinux_bprm_revalidate_files(const struct linux_binprm *bpr=
m)
> +{
> +	const struct cred_security_struct *new_crsec =3D selinux_cred(bprm->cre=
d);
> +
> +	if (new_crsec->sid =3D=3D new_crsec->osid)
> +		return;
> +
> +	flush_unauthorized_files(bprm->cred, current->files);
> +}
> +
>  /*
>   * Prepare a process for imminent new credential changes due to exec
>   */
> @@ -2544,8 +2564,13 @@ static void selinux_bprm_committing_creds(const st=
ruct linux_binprm *bprm)
>  	if (new_crsec->sid =3D=3D new_crsec->osid)
>  		return;
> =20
> -	/* Close files for which the new task SID is not authorized. */
> -	flush_unauthorized_files(bprm->cred, current->files);
> +	/*
> +	 * A session leader that loses its controlling tty hangs up its
> +	 * foreground process group and so itself. That has to happen after
> +	 * the signal handlers have been reset so the tty isn't revalidated
> +	 * together with the inherited files.
> +	 */
> +	flush_unauthorized_tty(bprm->cred);
> =20
>  	/* Always clear parent death signal on SID transitions. */
>  	current->pdeath_signal =3D 0;

[Severity: High]
Can closing inherited files before flush_unauthorized_tty() let a concurrent
close bypass SELinux controlling-tty revocation?

Previously, flush_unauthorized_files() checked tty->tty_files before
replacing current's fds, so an inherited fd to /dev/pts/N pinned that file
on tty->tty_files during the check.

Now, when a parent still shares the slave struct file (as after forkpty()
and fork()), replace_fd() -> filp_close() -> fput_close() drops the child's
reference without deferring __fput() onto current->task_works, so the parent
can close the last slave reference before selinux_bprm_committing_creds():

CPU0 (child)                       CPU1 (parent)
begin_new_exec()
  selinux_bprm_revalidate_files()
    flush_unauthorized_files()
      replace_fd() -> fput_close()
                                   close(slave_fd)
                                     __fput() -> tty_release()
                                       tty_del_file(filp)
                                       (tty->tty_files now empty;
                                        tty->count stays 1 for master)
  ...
  selinux_bprm_committing_creds()
    flush_unauthorized_tty()
      list_empty(&tty->tty_files)  <-- drop_tty stays 0, no_tty() skipped

Because the open pty master keeps the slave's tty->count at 1 (from
pty_common_install()), tty_release() skips session_clear_tty().  That leaves
current->signal->tty pointing to the unauthorized pty slave and skips
foreground process group hangup for session leaders.

The confined domain can then call open(/dev/tty, O_RDWR) to regain a
read/write descriptor to the unauthorized pty, since selinux_file_open()
only checks the /dev/tty inode label.

Similarly, if another task holds /dev/tty open on that tty and removing the
child's /dev/pts/N entry leaves /dev/tty at the head of tty->tty_files,
flush_unauthorized_tty() checks the /dev/tty inode label instead of
/dev/pts/N.

Checking tty->tty_files authorization before closing inherited files in
selinux_bprm_revalidate_files() and recording whether to call no_tty() later
in selinux_bprm_committing_creds() would preserve the pre-patch invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D12

