Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F364D606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwgkYa9J
Received: by kanga.kvack.org (Postfix)
	id 887CF6B05B4; Sat,  5 Dec 2026 02:40:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 838496B05B5; Sat,  5 Dec 2026 02:40:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74E386B05B6; Sat,  5 Dec 2026 02:40:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5218B6B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:40:02 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 454E01C3D14
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:55 +0000 (UTC)
X-FDA: 85509130350.11.CB68288
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A3D1BA000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TwgkYa9J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796456393;
	b=e3byYuhc11lOvg6tU2vzKChe46pqW52DExQQGJO2k1uuD4hg5o00aBLViapAbHKFR6bfF6
	gxNzIzSQsOnfH0UAD2YkM6vz8yvC8d/HATk+Tt6hhT+K3DkR/WlSvOD/VrEfBBWkZ8DAXc
	zy/Ge2qQd36bxwG+7ZIJXvzKb8MAfYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796456393;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1nnJR6Rbu/MjglOHIZSpcrCouYx0Uhz9OrC+57ZBKTU=;
	b=jPSiPfexU2h12cRE8nO1k8RPXkvtFDE61PVkHPUIimQdS3NEckEw1PgU+jyoJgyQ+shSAK
	QAqMLjw9JdYCj4VRyKcYQwStJjJYTJeAOFrexHE7MThVbAU5/FU8EVP9zm5EjRu0XPSwIi
	qVmwaI3rNZBQ6dD/1agAG7m6LOoZ3zU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TwgkYa9J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 973C540315;
	Sat,  5 Dec 2026 07:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B76A1F0092B;
	Sat,  5 Dec 2026 07:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456392;
	bh=1nnJR6Rbu/MjglOHIZSpcrCouYx0Uhz9OrC+57ZBKTU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TwgkYa9J35fwqOjxVjrpNRkRA25I3KLc41WCrPjj2bId/SUITcBK0yyRrMP8y96Gh
	 vApJ+vRxXbv7X9AfRz1U1Fi3CS5mNteko/sLiTwvBilYYpPonSZwQoa8JqHMSZiGoO
	 CWEvfKXRFB2QjA1uRU/RsPyXZAFUoUTirurpd7wfUw1CRxGuz4j6xIgYdKXu6O3H0P
	 7304sIHb1Wi1nxaMK7bK36+OMPAFXXXWKB675GlJ8Sq21LbZcmixTV7VpZrCvZiI2P
	 1Zofn0w1+MJpwR2o2Eqi184RHev3SB9lXM+nErsEms2M36pXrOsHpTZ5/5sBJRcfn/
	 ZQcCGeienSiRg==
Message-ID: <sashiko-outbox-251237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 3/7] mm: expose WB_DONTCACHE_DIRTY in bdi debugfs
 stats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Snitzer" <snitzer@kernel.org>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>
In-Reply-To: <e44228a04ceeeea0458e086b857c121aa24b8a41.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
 <e44228a04ceeeea0458e086b857c121aa24b8a41.1796367526.git.snitzer@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:39:51 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: knxmfgwwe37h6aw6ryeidu9zfwu6cbs3
X-Rspamd-Queue-Id: A3D1BA000A
X-HE-Tag: 1796456393-886962
X-HE-Meta: U2FsdGVkX1+C11w6mbE7I5v4qOGQTQvKekwkUGz3Y/rvuArYRB6w+ku6XYsUD/tJaKkLJVLmHC4NwZpAg4aRhgY8/tVtQ5YFcujM6Fs1K8GAgxNK0lzQBy0N+66KHyMs9NbxwZcZRKirKb8X6jkrnvDieJuswGZARZzHoCRzi31Xpf+GbTGyywNu63F/KmS9KPXUaGQWhOGHBOZbRaA4qwSuygXCVSs46h5Dn9ARd2WLKHV2ymNbCwSgcjYy57YkD4Dy2tHTIjxqHjbZlKubcMvJwGmJ1erBChCPxuo1wSpc6II12s6bMY+0gBF5RgtYGg2mMiuDLu+Vkryf5rq+gAnsB3oKaj5S23AKacY2/D2bIM5jc67Qjbh8bagW+KJq/9j3WxzgA4ILiwOGlPii0YMDM99mwq81q6nqU1NSCzFlsxo9jucHVkErpvGFSUFKj6ASx2JFMuqxduyV1NmFGnDmjjyQ2UpptxgW/IF8/R1ykZWWOJAugnWhfsWRmVGq0+8NUKdsp1+15kimC4Xg5XheRLFVGdl0WC3UTmb59ejyu7lUDlxvdHyFn1ec3gm7Zut28Qw9TL6riMacj+i9MgycWG1WaDJz9wjHCzrY9jAjAhkwinNlhF0iDxGZKi90kWJo8sDjaaY4G/kTSDFQgv9V5uKwqpf6/TMjIXvK7pOMuSlfUakIEPuiehralJeDso4zC4y7jGjf0gEP08m2YVeDnRFo6uRVSBRMcEt3TjYyDruSKHfTqReCK4dXuNusLfyWyZiNKWw1wEhoXlEQR7bI2V9saaqo8O8tylTCmI9tpWrxxgQmSIvg6197pykyQ2rM03ovDgBlzWOfeE7d6Uy0Tsyo9LkkClO74vORa1UucrxZ0r+LGyIVpJ5Te7escsPfbSsRHJ9Bz0ohRw/yng7L30aA51xt78qIJJ0+M4p3mjgnLHMQxH+9KJVANDfqRl8jrBtZGVdyrmWynHg
 dvbewU5A
 YRcTcqi2udecHc+jgnR3OkiyitfqNx+TuUJu5D6272Hvjtfb+DZqtrKL6vKESmd4LkfogCiJFK5irJCaCucd8bw6Nc2mOhbf6Z3ZLvkqOuy5NCys537OQ/hPeoXlgh4D3suybfAdLSIfRz0H+mY38ZF1CAgEiNuMeaIZ6U4nh4OTpofxThfVb+OnD9NldmcD0ElFuo3LNy03695+h2j833XdUMRR0KgyRP6hr/uiVXgKa5pl3Zwi9F0icwadFbENx7lyV9m7PnfEPUkSAsk2Ok+7OxCC1kIYO/T0qp8IUoG5TuUXSVnm3D1dUcod1nDfk6F1cVxdz5JroT0foAGqT/ncB7mDvhIQiJA8uoijal+et03GGvo4k0LeiBc0mfa+CDYaldVVnkO2XrBLXEFg66/KXIykWCxXMGc5nwN6dic/+X6KM2NsaaKwm0SUVpqov6UNIxhkbydig86iR6XlHAFZUzT81i943kmq+s/nQ4lI/Q2AN+yVVY7IpLvj89j7SXvn2fzxGG/1ieVmfmV53IL4As42faa7/WgtMAl/71LnDAUiq2qhMXoSwO4Q8+riHSO0A1p/XA/5c0yhA4mUbJ3jjZLDPRwOfEHdEA/2vBQhiMXzqsu0rvITjxq2uDDXxu4EoEpIx0Z0+3btPcaR8KbcHSPvfPYLX0O+UmGWiOfu8IRjodE5M8lF+Vqpyhl4VRsdmZsY8BLjYJbnc6ehaokdX9DkIWAwpwty2Oq9kd+Hoc1e8qKl8gzo3rA3xob4mO9jzJKtlZJXG3xFUpzPwYJENZiiJ34PcWnZKX/V4gEVJcx5smYClBPixTPswFaWpiH6zVIqbg3x9k/1fBXs5yu8jpUPO8JKfcRNNx3Ukosa17GI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: inappropriate Fixes tag on debugfs observability addition
--

commit 5841700cd8241eea3d1a00583bfee49db3219ddb
Author: Mike Snitzer <snitzer@kernel.org>

> mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
>
> The per-bdi_writeback WB_DONTCACHE_DIRTY counter drives how much the
> flusher writes back in response to an IOCB_DONTCACHE kick, but it is
> not reported anywhere, so the DONTCACHE dirty backlog can only be
> inferred from MemFree/Cached movement.
>
> Report it as BdiDontcacheDirty in /sys/kernel/debug/bdi/<dev>/stats
> and as WbDontcacheDirty in the per-wb stats, next to the
> Reclaimable line.  Use wb_stat_sum() rather than wb_stat() to fold in
> the per-cpu batches: the flusher targets the summed value and small
> backlogs would otherwise read as zero.
>
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>

[Severity: Low]
Should the Fixes: tag be dropped here?  This patch adds debugfs
observability rather than fixing a bug in 88d6f128d06d ("mm: track
DONTCACHE dirty pages per bdi_writeback"), and a Fixes: tag can nominate
the change for stable backporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796367526.gi=
t.snitzer@kernel.org?part=3D3

