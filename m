Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24E6C606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI7O0I5R
Received: by kanga.kvack.org (Postfix)
	id 4438C6B05B5; Mon,  7 Dec 2026 13:06:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F4BE6B05B9; Mon,  7 Dec 2026 13:06:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 331446B05BA; Mon,  7 Dec 2026 13:06:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0C1666B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:06:15 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4D5C0C0A86
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:06:14 +0000 (UTC)
X-FDA: 85517966268.06.47F05D0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 91FC8140009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:06:12 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aI7O0I5R;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796666772;
	b=xJUTu1VHXsDNkv6dir2AIEhedNJ0wPEe36Kd3G2crqt8Y25YnUWTNPWs229YBpTYs58oaj
	nK5fitY46j7HZM3mjkZ4MNyWflXKwA7s/lz915UrTilXPEz0+9MRNTbt4cEjY6GK7Ngmwo
	aRa+jFomSVo81+r4hxGtLeRFK9Xvqz8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666772;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p09yniPevgh1cfCSR6T6e1eyl8jT9yQuCXwli0irtuU=;
	b=VuCf8WCD+lUsygPSAuHN0aHxM12KJTBZ37vMQwWfaMATfUwqENIGyymI9dJaXDmVn2+i2R
	85Zy6DdQOY+gBuO7N9/oXocQxSYtg6YvjAST5skuHtzhRA1/R4Kw7Yp5WsLpnw/yNexHNx
	ZQ3H6D/PZS52uH1RFDmNucVmy5b1+fg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aI7O0I5R;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E51D141A6C;
	Mon,  7 Dec 2026 18:06:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5D31F00A04;
	Mon,  7 Dec 2026 18:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666771;
	bh=p09yniPevgh1cfCSR6T6e1eyl8jT9yQuCXwli0irtuU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aI7O0I5R/Vu3H1gjWFCHr1/8bj3u/DVY1gJau/RMHcG3NXCEiqQfiR5rqFs/5QE+c
	 AnRJ/DFbK40iCnx1+eUQ4JkpfRewxaFN38YppC9tamD7+VcTlaL/xedKZgkXD/0gaa
	 BR70D3TuvixYmkQbgKWMnHfovK66FaiFsr4E4fDMOC8exozA4P0dobQr8VdBAS4M4C
	 uT1y90rBngT0ZVmEmbLVhDHGLMIPQgfORs/ecXxzTvGUkfFcJ1b9k/D3NBkAzX1zx+
	 fvB2LHwAjGoV4M7SvNt1MfAf/w0lTq+RjxB0w3QYr9bZDt0rpBfsC6HIct+9LpFpyG
	 y/L0nbS4wFt2A==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Chris Down <chris@chrisdown.name>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Paul Moore <paul@paul-moore.com>, Kees Cook <kees@kernel.org>, 
 Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org, sashiko-bot@kernel.org, 
 kernel-team@meta.com
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
Subject: Re: (subset) [PATCH v2 0/3] mm/util: use FOLL_ANON in
 get_cmdline() like /proc/pid/cmdline
Message-Id: <179666676755.4233.6979239765704391793.b4-ty@b4>
Date: Mon, 07 Dec 2026 19:06:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 91FC8140009
X-Rspam-User:
X-Stat-Signature: czkg7mm6kykrco9gu9hrm77gmdfx3et3
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796666772-212631
X-HE-Meta: U2FsdGVkX1+Mn7kvd7VcnbaZFVbN53Pgb6fB9SQbyxhBkAjoAd3rIl/U820v+4dx4I2Fou6ZbpxSG5fUmDADtJTgtGxpRQlfUy85TgBiEKrwOGGWT7pUOTRSL09TVeci4LjYYKUBBfb3i80QeEVOBCmnQ44fly/gfJ0V83Ma1hQjAEDvhy4a/MFB47IXlopnmhT9NtIXbCaksPXY3TRLFMRCd6PXXvo7RBXD3roiJkkHU+RUN0mKpm2HimD4l5Qs3ZrYqTL1wOHyP6milkz8kfgEAYR2KlpR0fR53muoiYwioOrCHcaRQ0TGF/qExO3fx7FMA/0tYmXlCvj+EYBaz8DRHFowlw7U9csNvS2q0/6Pzdgsln3CDqJ56FePv9/yfIHZEhwCJUfVxVAS2SwFV2EsjZhK/4lGx13HJ0IhvYHqfEhnREMaOQyVVG5MHqQ01aCMVIACTTcuebZy7pZJ24NwsXsTigfPVVZEI7breE9/qFTw11gUo/jxPk2Y63l0qLgw8OHT6DSPMH5CBMgNpzLJFxAP25GeuQACpeEdyqRtCYPKtQC8ChbcBfBsF72gSMgSnq3kfSc4o0HAe3BnwTUni4rZ2EqExasGOwgu/EdpD4tVXCdMKdGjpCGBcaQV3zxxDoPS+C/jrprC4MekXFIzjnMrAxf7t2cHmmOdw9IHf2GeSowOd7nplQpfSEE84keTVk0J1XWGEv66gJ+zgDMJalRNhvwNb6WNuRFFlqvu1F6DG8J7qh84sjA8irAEJF4aA8wobt/CCGZrz2DD0VbMhgZK7B7am8GBAMbzPIxgkFiD3VaN7rQ89wifWHdYc/dm8vG7I9Q1XivhPZzXWZ14OXVo7hAJ3c3qK7r6qwxHga4Gt0WeMKhIqVeYgERvh27zi93JTG6es05Kt93hglvzz4hcFe+LEFQJirXpXLrjUlJMjU7BWeW2OK5WgG6Ab9t34sDRR/3L5tQxzyx
 84rGlZo4
 egqKDMn4KbifI4MJ0TZpKxcZGJtM1fX+ewH8Bm0788YzcoABHQw+BCksmj7PAPdSf1ILt3lTpMZA4PPoe0m8ohIDKZez5CUxyP/35v12asNUD4wO9hFhienGHUdfpJUvziKo/ME8IOs+0LgEw+nULtiqW4s8kBnUSQC9GSNZzrJY7nMsyej7jnduDvl+/JtXtTeBkOD+yl4rzlGGdU5MEuwgfT78yfK3nG97p+FWQJOvZPeMEyKJrZpk/xjT5aVkm8LCbKETSBZ1Qw7D/f19oXXTWNo9oYLcZXrvSM0y1KYlU81lV4L4NM6lgG3wCwHTPJAeUS7GCSMqieGCufeSv4SZvc2ykjpZ8F/QAEdrzeFfmKzoWJDTUxx71eD/7Z/zezy94rinUwUXGVQf0f0zQDDPXf54XrpeASYVIJHeK4J5g1ao/24Gi6UPLvI76KCB119pwgezLNcTNUzyKqBQ5jJOPg0xNGdGPRUSVhNltWItoPMQD54LY2WwWodKOF/NWZsdzWeNMo2lV+hs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 18:18:01 -0800, Chris Down wrote:
> get_cmdline() reads a task's arguments for audit's proctitle record,
> Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
> messages. Unlike /proc/pid/cmdline, which has only read anonymous
> memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
> from file-backed areas"), it still reads whatever the task has mapped
> at arg_start. That includes a file on a FUSE filesystem whose server
> can take as long as it likes to answer, and some of those readers are
> other tasks, or msm's hang recovery with gpu->lock held.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] mm/util: don't let get_cmdline() stall on file-backed arguments
      https://git.kernel.org/mm/core/c/5a9be3fc
[2/3] mm/util: drop FOLL_FORCE from get_cmdline()
      https://git.kernel.org/mm/core/c/6b0b00cd

-- 
Cheers,

David


