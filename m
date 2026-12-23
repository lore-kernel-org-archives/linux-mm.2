Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2420D606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S68dFmAY
Received: by kanga.kvack.org (Postfix)
	id 3B4E96B05CC; Tue, 22 Dec 2026 22:22:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3654D6B05CD; Tue, 22 Dec 2026 22:22:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22D2D6B05CE; Tue, 22 Dec 2026 22:22:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CB05E6B05CC
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6830F403A2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:14 +0000 (UTC)
X-FDA: 85573799388.04.CF42E7E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id A2E66100013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:12 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S68dFmAY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996132;
	b=UZmFylu8Dq78Ko/P4nQc2yuWKf1qX8K20BQvPQhy1pxw5q8f6t3akE2D/0Tkdg2zH7xVUw
	II+S8DMAOx5gY2NnNUtFBzIRd47Wg6EaEH3Lim3A6+wwNyMzmqVgGRWrHoSQvIaZe9Zexe
	sdbYWEKmLR1pUlaUDNyMb8Ew6js7V6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996132;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g4YUtMT4bXxSZs98StF82yhdy9C8vxpcC6VOjINQlIU=;
	b=nMXdnVrwQFK5dCVGkE4p6hy8zrvWMvcUfTviFX28NpPYUGeppsP7+liZkXtA3aPF1zQzL3
	LrZ6kIN07XjpcqDq9rrcRUgdlDM5j7HAOI1lwE9uda8RNMBiDjnUq/VI8qqbQHcTPfRob5
	W5o6Tx5zaOZY88jtlR+ggLdzGA3YPf0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S68dFmAY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3EB8060E6D;
	Wed, 23 Dec 2026 03:22:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12F91F000D9;
	Wed, 23 Dec 2026 03:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996132;
	bh=g4YUtMT4bXxSZs98StF82yhdy9C8vxpcC6VOjINQlIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S68dFmAYIu/Z14E5wuyZEbzePlnT7dhM7E/LgAJKJ++5BR3POb080d26gGjNpaxNH
	 3lrq4mThySOvyb0/90qtIDwS5jYp52XaWRwZw+QvcIYbrKc/AeWFCqUxoExqbzzn54
	 wfedr6P3Ar/wmgu3KkJfGVMOcXCQHpVT0tso5IZfsRHh3B7A6n8UzSPkRcUw/RkK4e
	 fHToBOCT5wyb4T5usqX8Zpogv/OTSLd/PTWKRmVKMo+mgAwqUGjpDGiS5Vh3ADY+tO
	 2U7g21n06IcE/4Q2tpNBM6W4IpsO3nwp1LU9X8D2ccR3x2ZeeQtTlDzg+rm5DhfmkH
	 3seMExaCMc4UQ==
Message-ID: <sashiko-outbox-285382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 44/45] maple_tree: read node->parent once in
 mas_ascend()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3gg?=
 =?utf-8?b?KE9yYWNsZSk=?= <willy@infradead.org>
In-Reply-To: <20261222031645.121343-45-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-45-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:11 +0000
X-Stat-Signature: unmd971iww3cdk4pqi33ojisuzqcirj9
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A2E66100013
X-HE-Tag: 1797996132-510961
X-HE-Meta: U2FsdGVkX1/YqAdKX1KF/UYRHnxDGqAPYm7HBMWuuqdEojahu+I9aKGZYhltbucMsW+lrTGHQ0iKb7ZBTKz+guMmi0ntbZnrh856v2tHgnOZ265iI1l9MsuP2gQeHh7TH7Bm+ltIefEPKyCCvOrJFPwUcuG8ftF35F2IjKRXhWC2pzBVX8vSDPaaNd2kGO/fkzWkUKWlAzOgTB6i/30f5pIz7zwxVi/yws/eH/UZgsMlD7bScY6S+hQvtE2oWdirCJ+VfFLePJF58cpDksK7v5A5gGrFh8zNphIK4EpPrpMs3+VxM8I0AxVsP1eANu9SDvG8zNEBm+dXpl3S6i3dIlAlCSeK52KaRPnHdcG6VG8udgSCUCDi/N2lt1VqM5fDSaewMicluKl2INjyemj7ktDo9+0xRETC1qbGRBF3Eg435IrZMAD4M11LsmgA3+2xTWk3XdgrOzmLL8XOoA9AS5bQbCKiRo2sBYznRPKaTscnMuCp6lgAwbJu52B2F6gSSHWiwKy4iQ6p/kahuTsWy+f/AeWUff0dCoSn2nYF4Id126zBZOBmsLkYUhriLBSR3CoTOgFUyQm59uQ6OIxR78d4bNS7qzJ8Iq0pW49G3gt2rJj+jMR8/suFV2IC2bhlww1UyE/Fdek6xP4gJlG0/BHkUjGNIAiNNo85/Hg3UoXTThTL1Oc4VXs5wa7nMs6mYikeFtLfwbUP6RnsNP9jrHNu9ZHx8cFJve5iAygja1c7olOIjo/u4BlAwoMbCq2IWVlG8UacWXTqx9mn6RH01XSp1/UIo9SyTl16LqMsGF+rOD1YYaD0onZaQBVJpZNKZkPE3Sa7GQAgu+tyF0UhzlfRSRykr+3TSREGsxwL9gqZx81YagdXD6kRuWiK3RRPkFGNSTGy048+1cRv5/gDzsNV84uIhDgrrSFlps04msFNauaC+tC+vtmSOLlsMKQYGsVrx6bi1/I2mMc+jHA
 bTf0H2EP
 rksGLogjsQyByvmCgiQG1gFeV3N4YyTxltvZEAUa7r6oCCZ+b0Dgh4Vwmg2jadjungJ2efq13Vhn3ENLkp6bXu/quijvXCFX8spl/K0b+lyYdJVUwgR1XXyJGYZSoEZnXbpDjOEIG361h49lUVj3Hn3pOZD02EUaUE+IolOfEhzZ5VMQQveny2SjVWjC8d7lTfYbwJGkWqC4xn/qfb4e/EX3edGjAC2jMdjH4XClXz8rWjULdYWzGaZVo4sjEP6C8GftJFSRNCJIT+Kqndy9lABORYzFM2yLEydf+0daxYdiR8q+Mkpj9OmgcFmH2Ue9qExoTcawP8gn+BqZyknhcY9+x/JiBl1e6W7hmVuHfUhF98OEcCfRrHvJtTjFhc+4zM9czHITCZKJgCpZlIuqV0BikgTVzpXLRPA081r538tTFV4Dt8EVNYknrw+R7dSXOkFEy9c0Td+Tb6iyP0MJxaPs0CqdMlkhJrxn/pBG6wKU6KVl4jp8IQ6Z2XQTJ83x6vLEyWsdOcUGcExIh1DlzTMkVZcfbPSgCD0eZc97eg38AQFO+PdioEqsmB7JkRA7Z7r6SIc3AyqAa/4gS2IE7kNSuROlRJBzdpdomC+TG5jtKtfAdwW3+XIqKPLn/UjULOxYJTI5bNtFXgEW4cZ+nZQGGb2fcgrqz91uuMK2Xk6XxCqWmbuAXA30jL8VcMjYoouwMoESwT+D5Is97XAhah3LLGJ7W20VfUCzBM5Wase8Jc1Q27FEj0n7dXkQX5k8xgEMxfH+4b3SYLzAMUnlxHdhRcdqzGkH6ds0rEmR4KMnZklc4o0vQo71oOeUChqJHZ4Rs+COLBK6J6tiAihH9Dozy+izp1BN82ho1gKMoAPqzpbSchxi8y1NtXffhRnqgS/24tVKPFxzujJvnQKPkv0e9FXZdFBO5zCzXCkYstOdwyoI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: commit message inaccurately describes 32-bit/64-bit
  reparenting
--

commit 277f176ffc771a26ad773c07c17a79f79511ec89
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: read node->parent once in mas_ascend()

This patch adds helpers to access node->parent with READ_ONCE() and
WRITE_ONCE(), and updates mas_ascend() and mas_parent_gap() to decode the
parent pointer, type, and slot from a single snapshot while checking node
liveness and MA_ROOT_PARENT during ascent.

> mas_ascend() read node->parent multiple times while decoding the parent
> pointer, type, and slot.  Under RCU, a concurrent reparent between a 32-b=
it
> and 64-bit node could tear those reads and read past the pivot array.

[Severity: Low]
Is the commit message accurate about reparenting between 32-bit and 64-bit
nodes?

enum maple_type has no 32-bit internal node type; mas_set_parent_slots()
only encodes MAPLE_PARENT_RANGE64 and mas_pval_type() only decodes it.

The torn-read hazards in mas_ascend() instead come from concurrent updates
of node->parent to a dead node via mte_set_node_dead(), to a root parent,
or to a different 64-bit parent node and slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D44

