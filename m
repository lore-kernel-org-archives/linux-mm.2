Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFA1E606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa6iqe3C
Received: by kanga.kvack.org (Postfix)
	id D782A6B05C4; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3EE36B05C6; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB71D6B05C6; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7B4BA6B05C5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D4E4AC0594
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
X-FDA: 85573799178.10.9E055B1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 30E8640006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:08 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pa6iqe3C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996128;
	b=1je0W8dZrNGG3v8Rh0sSS+D44ssfVmo5jAiQbLZIgGCc/55AMNyxOTFzGwcx3aAoxW2HbB
	YDiL2YQEWUcCaYYSOtDdJCBnKYOum/KMp6Ju+JHUqVrdhsKeZcSO6wlkpHPXSYwyr82yaC
	6JKvdFINPYWiuA7Hq3iGicX1P+qu3XM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996128;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZJuiUWp+QCAnWZDHaZX0BDTMndU2wNX8ZiQNx3UqYXE=;
	b=sQUmqXcwJosbMca43bXJhfqfeLnB/Q7PnZ9V7G0JEYhOsxrearKjfWbbycMY0BYRl754cg
	8RvLYOloldmFom2eAvMK2c6+IeMmebzJxpEQTEg1NDAS+SRHpOqb4XCkBMw4kT0tzYDQsq
	8gtxfI9yzw4nDYykPqteELgB78giaLc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pa6iqe3C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B86A260D2B;
	Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F92A1F000D9;
	Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996127;
	bh=ZJuiUWp+QCAnWZDHaZX0BDTMndU2wNX8ZiQNx3UqYXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pa6iqe3CHmy/c2QtLqx7BVdgSBZ3wg3G32fSdM0eMTO07yJHJNjrX3la+2OhShboW
	 7n0ovq+GWcDCJWu2iaQijjF5CUV4NboqkAAZnm969FSbYRPNsxh7jvFIx0hlvDHmRb
	 koT+5x0WZht+bGbfrvhQ3iQ87W9PlG2Q83oe6qoIbYy7HqAsjtzOoqyTgkx1BfQHgc
	 UHyrcirIOU0iUQFWlslMel+glePwWgvncNgd5zILlp9XOjtBEvm5vpfRFlGr1VoO33
	 tEdde87wWvsmXMVKZNY7yYAP8opIfj1nfE7os+dcpOPt3GOG3/CT6zc9U2scBXD101
	 tNGHUJ1tv/cMw==
Message-ID: <sashiko-outbox-285371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 33/45] maple_tree: test mas_store_root() status and
 iteration
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-34-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-34-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:06 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zda75bcpujajzhhbuyyqwcwajzejnbwb
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 30E8640006
X-HE-Tag: 1797996128-68781
X-HE-Meta: U2FsdGVkX1+R7zWmIpzCgvEVwYrZigKQjHr4qQlbiNwwEWvcQrTpaC8wrdZixHs0QDDzxltevW/4pQSuVBNuD+1gJUjn5g4vTv1Mtr3EhxldUvobpXq/I6C8GRPARQV8L/a0NS3zgMY/ubJVwzShVU20pGc0Dt5R1ziUVVBmvPqDNZTHcaCXDMj/bxGnlZm4RY85uLCifyLIfBnB3o+Q4XzgnA6egongVZ2zdEe2eDfvDSP8KTg8C5+5K074MLEhv5YmKEL+pfM+b2TSb3tjEepyJUqM5O2xXWCMlfb0p2HT19ozmH5biIw5fvgkbNQBnw3gnd/vga4FSO4PAIvnPnIf7YB0+qcfhmrhSIX51K6+FWeLjoTSl5MCAfzrQBRf1pdgE03knnUdl7nvlzTsfzvu/EMNGbmGAngJEgZGd+trcu29hca3cP/TXz4HYfU2zzDmX/7Jprjm85xwfO4LVLXzXwbCAvntZUpvNATYCpmW50d03zMq/cNrgKfphiKT/VFRxRh0XBhZuw7PwlZiAnDeVcOcayJXQzutFfPUHxJThh6Qn9eAZ7cuDXE0r5mJGo4leWH2MPw3uzriaaJkQ9dhfOT9MrustcMoZuwd2yON+x7jGmR/JwFl1aMkeLv9w6gH0lS+SALctU2T0s1+Z1yZW6ahbFHg7uvgmRZQXdtbmNz+NfD8lsWvybmqPs/unrz5JtDjSDXHN+OZzJ+WnUGb9T4DyKGuD5/SbAtACbpwrMXtSaB5z7ZAoi8FcNeNp1DDeToWBSMQDYm7cjPiHLjWmrsnZhARdrxTyVpiavicA3pFF2NLoq05iRQ7HlWxcjFbPHA+Mj6AzgOLSCgXWAGVOR47sWMPIzpaAiUjiLICbalDpQ9yCX/4LNS/9iPnY7aUmpYQTXyxJDAeXXffhEyMPVLA7VLCNgxL21xlA6oR3uEEngktviduSJvjZuY5uLtkB4k707NSZEmsx/c
 g3GxtmcV
 RKeZn4+XDjm4bt+hKzZGalhSRBRpfDcVBhT8AJFfb7G6RL1N2w2Tnvqo4GGH79SWNr/HHSXEnJcv5cTv5BzHnOXZi0FkSRKW/hSt5nOGVVx3paWiwkvJMB63VclMJpXaTaXvrx4u3S1sQq1IgofU/5lWCvuF9fTeEGHGLzv04e+sKbVMV2zmAGZUnMosGHmzWjKdg3VpPe3wlYi3tu/qXX6ACzW30q+DG61vnAC0q7k4J5uKtNUjNqTwFIdhbYYD709FhhyhQB/wcERpSj7AsaE1T6XGtMA5hrTtb0oX9nA9oJiTFHzQb1RCVXHuQfgv5RCg9ejVE6YTx3L4dHy7P6w9GDTuEZS2iwr1gWs3WOq+PqgVNqBvGnd7nKl/tiBhvQXTM96S0i+lhA3sjmf+FBy3mGPuRwXrunwQ6fks/RT7g0bI5mF9NoyDMY6oTJwSmQ6bSKsrAiEgP4DmTMKGhl7MgqPtjE0bjeFBAdN6dIbXNo6Mrz+b5++MSZVWJPH8SVszdBJrPxYS5mUSFlo5Q5qkGBs2SoWsZtO4i+HVGcNTm5Xf+ZAjW+StqR6prtrSzUa/W9PzsJv/5hUY1/ptYRe61N9wsLQ81Ckh3upduus3n1LdLpWf8qGQ5Tx8mvEoSVoSd+4QByknR8asgAXcMDjMgsaVfDRS38Vo11SqNcijnRVLmMzngS3OzppNlSvdtA+1jO//gUWkFQAPbQWc8LJFdUPlO5wMREYr2tGP8yF3EILtFcKa7sg+B3keNTgvzKZvw7KMqwYVzZQE3poNZrs/OzbF6mHpYeKQKeFb3ONhnE/eGqp5ZbrHXBIUbnsl8TSr1den8QNffkUUfWvApOFaNh5g/hPDj6eO3LqUz4cOxQbc5j6bb/f9J7vY7J+/VWaYQ5IxxNfHBZvU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: infinite loop in check_store_root_status() on
  regression
--

commit f9cee4b532a81217c112d761aee2deb7cfaf0e10
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: test mas_store_root() status and iteration

This commit adds check_store_root_status() to test_maple_tree.c to verify
mas.status and iteration behavior after scalar [0, 0] and NULL stores at
the root.

> diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
> index 5218b9e02651d..266cb693c91a7 100644
> --- a/lib/test_maple_tree.c
> +++ b/lib/test_maple_tree.c
> @@ -4012,6 +4012,52 @@ static noinline void __init check_empty_area_rev_r=
esume(struct maple_tree *mt,
>  	mtree_destroy(mt);
>  }
> =20
> +static noinline void __init check_store_root_status(struct maple_tree *m=
t)
> +{
> +	MA_STATE(mas, mt, 0, 0);
> +	void *entry, *old;
> +	int count =3D 0;
> +
> +	mt_init_flags(mt, 0);
> +	mtree_lock(mt);
> +
> +	old =3D mas_store(&mas, xa_mk_value(7));
> +	MT_BUG_ON(mt, old !=3D NULL || mas.status !=3D ma_root);
> +	MT_BUG_ON(mt, mas.index !=3D 0 || mas.last !=3D 0);
> +
> +	mas_set(&mas, 0);
> +	mas_for_each(&mas, entry, ULONG_MAX) {
> +		count++;
> +		MT_BUG_ON(mt, count > 1 || entry !=3D xa_mk_value(7));
> +		old =3D mas_store(&mas, xa_mk_value(42));
> +		MT_BUG_ON(mt, old !=3D entry || mas.status !=3D ma_root);
> +	}

[Severity: Low]
Can this mas_for_each() loop spin forever if mas_store_root() regresses
when CONFIG_DEBUG_MAPLE_TREE is disabled?

Without CONFIG_DEBUG_MAPLE_TREE, MT_BUG_ON() only logs via pr_info() and
continues executing.  If mas_store() leaves mas.status at ma_start and
mas_find() revisits index 0, the loop has no break and spins indefinitely
while holding mtree_lock(mt), hanging the CPU instead of failing the test.

Breaking out of the loop when count > 1 would let the test fail cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D33

