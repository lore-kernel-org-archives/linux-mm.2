Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B2F0606A681
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7RGw8hy
Received: by kanga.kvack.org (Postfix)
	id 685476B05B3; Wed,  9 Dec 2026 10:27:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65BE76B05B4; Wed,  9 Dec 2026 10:27:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 599166B05BA; Wed,  9 Dec 2026 10:27:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 36E8B6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:27:34 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BAEE21C3BFF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:27:33 +0000 (UTC)
X-FDA: 85524823986.27.9EDCCF6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1741020007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:27:31 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H7RGw8hy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830052;
	b=y0r7+sjeuKQUJ+85itqDXWMSz5bohwezu1d7FmngX2CPwPTVDFp6HsRnla28V/9maipbWT
	WR6Do6MvyR/5EP2VItuWg7ISDpIw8l3li4FLf4GHijWkhMUdQOkw1wxPgM3m4gm7BQ9vVi
	3s6pgn6vGp+QINgSsErz6HUEA4pV2zA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830052;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZpjM5X/Hf/Q+kJvkZezNhST3L8E2jI8qlM+dMnVsF8Y=;
	b=1D/hEYU+vOLROJnfZD0i3UV/5moArWYnJt/G98elNzuWdJau7mKnx5Q/f94NBu7PgyExqn
	fluq3NUzw41IO/QB8kxC9dctxDB7Q95+Wy6SK7KQTgav4hDcruKBNcp5rVfmuqRC0HIFOE
	sQvWH+5Ihm2HjoRpqer0NRU6vFXQD8M=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H7RGw8hy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 604BF60F8F;
	Wed,  9 Dec 2026 15:27:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082E31F00A10;
	Wed,  9 Dec 2026 15:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830051;
	bh=ZpjM5X/Hf/Q+kJvkZezNhST3L8E2jI8qlM+dMnVsF8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7RGw8hyr4tXfCsqq4HovQoXVazxt7frRqB+05FkK2stxvjExJnLjckNUhvPZWB5z
	 x47XR67VgJFNBnYiK9kLCKNPg+PocJIk2l678eVFIYgt7NED8hLJlDbUNEyuALlexB
	 efPRZJgotkJDxxK9Ahu7DG+VUTkZ2SgFDAonHjwoALQKgrt2iWW/NG3UEmlsuGE607
	 b0uJarJuLZKyVUY0z//8iWGdHXhv/vhhW0W+5wIlDJs2FDJkUw1C89julM5YUZrYRU
	 XmUCIqvitG2SI/HsJtQLvUCV9oWh4ll1Bo61gGQft2vuRm4zRLdzonvQ6nzXmJg6h5
	 zx/Y6LBDcSddg==
Message-ID: <sashiko-outbox-259046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 13/26] apparmor: revalidate inherited files
 before taking exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:27:28 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1741020007
X-Stat-Signature: k9mg6f1dw3ifbgytghc9uqmik1t3zbrj
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796830051-589729
X-HE-Meta: U2FsdGVkX1+K7VAVqXyHfFh6u4+swpxdg+IqYwqn9OOcY22OgcoEBEcPO0Pj5l9xHcaMTO2+nQ2t//RTgNXNkwV18Jbd6TFTcOUyMWeVrH+4aX1Xll9UTu58YX7aFEyW904KKMlK2QBopFga9Xf1kQYbhVuvHYLg6Md5+zZz2AZQYSzoRIcYZkPZVGeLeJLoDnsx2CSJfJ4aLDLd8BKZRrU8pJtLohPooKnf1p0XlptmR/pi9Opae2g8qev/HzvK1bon/3WEsp4TrrkTyJzOE+V77yjul5UKLA3PXUQLHtWMlpgvlhXm1oTLJzfBOQBFRMxJpI9eGKhTzhX/EG8l4bcrKvFqhzcUz4EX6Mmm2/1Uft3vDJgEa378/dSKnycbuVGa/jAjej1pGpZv3iWm4RGmvFZxGxgcOw1Yl4IJSe5i457CuUyTXn2bY3ke27SSau1Xb5+1MBbDRZ+WzwqMddFiD25WoxcPSpIlE0LD0BoEJyKDX6axS4pquwBii1LTImv+yIYMPx/WSz3Dnqvwmzvu9vT1AHr9IngyTAmkyRjERTD8s4wAU/EpbNHoJNP7jVHUq4h1csPno6ztxs9zWLliNBBdNPcr60n2Vn8YfmWILHuXxbobVAYR3Zb4muqwDSCjCGS2oVS2o0LEvHWA90JL0OxP6Y0XUgJ7DlFdYvqHAmRYKx03VK7Pjsj2I4yDztpZ6RrnrE8GmCcE9ul2D3YFr8z5oTgwh7ZUEE1jQsaCFnxvHD42yymfKuMHD3XaFUao9hMEsQ6TReND7WustPam1E9DlSkLlF2GCEbtiF0iEhqK8+AZlIrcnhvLAVbWcVquoz+f3tpEQtrlTXsT5WQUVOfuoZnma64ZDmw/4xvHUxdr6GevSm9U6gxAWwpY+eMDLHNs/k+EPosrnYMj9JO+16onsPueD6aNqAC2NWsiu2IGXVChmS6Px5SJyACEwB+ei3vKxDO7kcpUANU
 sJYSQj03
 qvCjKZ+69JpRVokh00lBvWn8AyoUr55I17Eeg6Ib1rVHFTn6gmeFRME0rD52TGasNjW9uR2N1WTEMIMPpskDPkw5zwROGLRu0FbAc2ve621hXX+y2HQGm/m9oar5o1jxRq7Sd9jNcHueM584S4+itrmfot0raDkqrancRO9VdmjvJ8xhxJRxU4v3Xwm+FNv7VNceKITSU0wyOH4MP1eBZ4eMoruOlF/jkR3LEyemHq4UejYaF7IpA1TAIlyR6EnBIU28KSggjI/PDi0k+w8wFa3cluWJwfC+hE1qyUNPyIgkQiwM1ik9NGC65wPXkbpbyRDsQMAlyxVQDXdKH/V+yKDQtr28wUi+ivC1f3ZVapmHmVFa+v9lLZ5FlVZmbSPOCOA45oa9KsSigL0bqC9N7s0nKmfBvXs0xPB/AZZoKrZKQZ/GgEDWr62gb1Urm2f6Wy6wiPe3odlcitNUPxKU/hxZCJJcHUphGJPTZdM9SCjoCCZhNV2YhwfGtGnIyxaLflByglzyr8e+CToP3kRPm1cqdvX5N7xJhAGNRcnB7zu7WzNfXC50/sRMKx24WX+TJqx8Sd6MbJnryS1NMJZiiTFEZSR9QY/PE4ih9yingCXk5H/W6amJ8Xjgz27XL0N/HaxQmpdp7JydyBgumIQRgEolS98O7oKCCMLpyikvtaTfo33k8Y4mXkQiOJ5qjjIxPQnZArk6qkdSJaOCOBQDqli/DXW0gCIDrMTDl01F/Bw8AAyUcINFCECtf7VjC9t37j3hAfSD0kQriKv/X7FUETfUv8VcX9TZ54WttUY3MUf8qC+Dpb9N83TodabnKf38hbTeu7vd4P5bZ1/WIYvZU/HD12g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] apparmor: closing inherited fds before aa_revalidate_tty()
  can skip no_tty()
--

commit 3eab11eda9ff93c0c620484f45afd86611f42b28
Author: Christian Brauner <brauner@kernel.org>

apparmor: revalidate inherited files before taking exec_update_lock

This commit moves inherited file revalidation out of
apparmor_bprm_committing_creds() into the new bprm_revalidate_files hook so
denied files are closed before exec_update_lock is held, while leaving
controlling terminal revalidation in apparmor_bprm_committing_creds().

> diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
> index eaebc3c60c5af..e3d047f18be26 100644
> --- a/security/apparmor/lsm.c
> +++ b/security/apparmor/lsm.c
> @@ -950,6 +950,26 @@ static int apparmor_setprocattr(const char *name, vo=
id *value,
>  	return -EINVAL;
>  }
> =20
> +/**
> + * apparmor_bprm_revalidate_files - revalidate inherited files on exec
> + * @bprm: binprm for the exec  (NOT NULL)
> + *
> + * Called before exec_update_lock is taken as closing files may block in
> + * the filesystem.
> + */
> +static void apparmor_bprm_revalidate_files(const struct linux_binprm *bp=
rm)
> +{
> +	struct aa_label *label =3D aa_current_raw_label();
> +	struct aa_label *new_label =3D cred_label(bprm->cred);
> +
> +	/* bail out if unconfined or not changing profile */
> +	if ((new_label->proxy =3D=3D label->proxy) ||
> +	    (unconfined(new_label)))
> +		return;
> +
> +	aa_inherit_files(bprm->cred, current->files);
> +}
> +
>  /**
>   * apparmor_bprm_committing_creds - do task cleanup on committing new cr=
eds
>   * @bprm: binprm for the exec  (NOT NULL)
> @@ -964,7 +984,13 @@ static void apparmor_bprm_committing_creds(const str=
uct linux_binprm *bprm)
>  	    (unconfined(new_label)))
>  		return;
> =20
> -	aa_inherit_files(bprm->cred, current->files);
> +	/*
> +	 * A session leader that loses its controlling tty hangs up its
> +	 * foreground process group and so itself. That has to happen after
> +	 * the signal handlers have been reset so the tty isn't revalidated
> +	 * together with the inherited files.
> +	 */
> +	aa_revalidate_tty(bprm->cred);

[Severity: Medium]
Can closing inherited fds in apparmor_bprm_revalidate_files() before
calling aa_revalidate_tty() cause no_tty() to be skipped for an
unauthorized controlling pty slave?

Previously, aa_inherit_files() ran revalidate_tty() before closing denied
fds, keeping the pty slave on tty->tty_files.  With the split, a shared pty
slave struct file (for example after fork()) can be removed from
tty->tty_files between the two hooks while the pty master stays open:

CPU0 (exec)                          CPU1 (sharing task)
apparmor_bprm_revalidate_files()
  aa_inherit_files()
    replace_fd() /* f_ref 2->1 */
                                     close()
                                       tty_release()
                                         tty_del_file() /* list empty */
                                         /* tty->count 2->1 */
apparmor_bprm_committing_creds()
  aa_revalidate_tty()
    if (!list_empty(&tty->tty_files))
      <-- false, skips no_tty()

Because pty_common_install() holds an extra count on the pty slave for the
open master, tty_release() leaves tty->count at 1 and skips
session_clear_tty().  When aa_revalidate_tty() runs, tty->tty_files is
empty, so aa_file_perm() is skipped and current->signal->tty stays set.

If the new profile permits /dev/tty, the confined process can open /dev/tty
to regain read and write access to the denied pty slave, and a session
leader also avoids disassociate_ctty(0).  Deciding whether to drop the
controlling tty before aa_inherit_files() closes fds would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D13

