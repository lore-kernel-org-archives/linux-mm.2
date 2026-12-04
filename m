Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B999606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bKutGPHF
Received: by kanga.kvack.org (Postfix)
	id 80AF26B00EF; Fri,  4 Dec 2026 13:36:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E3036B05B1; Fri,  4 Dec 2026 13:36:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7205E6B05B2; Fri,  4 Dec 2026 13:36:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 526376B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:36:38 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D9801804F1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:36:37 +0000 (UTC)
X-FDA: 85507156434.25.68283A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 0F2E1C0014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:36:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=bKutGPHF;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409396;
	b=qDk2W04oL6JvSfl50AcPJOtwggZOY6NYhGBfFk5l1ghkSAslv6LrbDSx6DPCYJnOmTlSOL
	hnvYDPPZIuPElz0HiMAQTgY+EyGG6TNDN88MdyOxBEtXUiKDr4I0gXQW1nsnrPJQf5As8R
	nLlVLQE/aXq7LAOdCEkjkVxtU8UW4Dk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/WXlSe/KaLeOm870iQkHG8i48aArwy3pUrSmKyOxa08=;
	b=f/M78c1U6B5aOEX1lzf9FRsSecGVzKvcKM5D1efRJW6IUauRN7YGic+fnlIxKCZ+CWAbZE
	2UP2MkAnYL3xWRYqIAn43xivdz9G9Rn3huV20+/SgMHTVO8SAPhKmhFs8OG0dq1djy+0px
	/REVuUbx1mXO96ovWWmehbOXwr2W8U8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=bKutGPHF;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64FBB40923;
	Fri,  4 Dec 2026 18:36:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B921F00936;
	Fri,  4 Dec 2026 18:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796409394;
	bh=/WXlSe/KaLeOm870iQkHG8i48aArwy3pUrSmKyOxa08=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bKutGPHFavtVP594Go/DjfyK00zlKg9EYIUkKM2Ltq5BYKtxAVt2XVe27dxqdCeHU
	 8/Xr3oGFLrN9VZZCdtsd6TxoPZ4lse39DAUNajljXtYYAqmshoxMM3VXm0DkRbJcah
	 8XE1FfpEJjDlw0CoLmnUMUdoLpwGAGVTxmnngi9s=
Date: Fri, 4 Dec 2026 10:36:33 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Usama Arif" <usama.arif@linux.dev>,
 hughd@google.com, david@kernel.org, baolin.wang@linux.alibaba.com,
 hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-Id: <20261204103633.26237c8bb4cd7602a0b281ba@linux-foundation.org>
In-Reply-To: <sashiko-outbox-250362@kernel.org>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
	<sashiko-outbox-250362@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: i5qddkqphb88g78xdf5373aiocu64itb
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0F2E1C0014
X-HE-Tag: 1796409395-690764
X-HE-Meta: U2FsdGVkX1/+ySAsBqrrn5lwPlMrBTwtHkJTA6BlGQtA6pgVLamfsvtWL2aKgvs2SVjR1m21VI3hK3rW6GRl+wkWXcZ+yqDIgswjYRF6S/PpDnXN8WbahcyCBIN55M06tO0BygoRNDoZDHv8sHqOdNTAnDJgG3wJkX3Np/mVZJEP7rgSflvn2BIOw52XL2H5T3J4291hOnHrTo3xREkkJ+Hm2TTuFje0JreOfGVOczlXWLTzh0Id393y5E1ECkSrPKkKkNeKcFHRvg4a+tmWXwqQBQ9bM+5loEjRU2If70jHyvOHbz4tLBtxRrkd9Ui4tzuo2Hp9Vz4tnXct3pIt7qmZYbe2v0tJyKraeWsfj9/cpXRiWdM3Eb+FgN5rQGr7Pzi4aDTLAE7yErC/sS85RFfM0o6xJvxRemnzTv+OuMG+kSVMcc4hKcQQLyNW0y2olZ1XFPhS2c29d6ov3XkXbiTsXCPH5GhnzmEo1UdsqrwSl0A4qAMOQWKa1KszYysaCjXznTi3vUgqk180MtrcKxbH+0YQChXZLZRXNH7sU98mUvtCkxryIbLsasw9DuSQEkRIfQVABbPllBX4s90PXC/b9dPZaXsQQ2gAzgWDtC4fcUB3vcQPYwT/8fU3zNCECZpRYrNNd+Ez8ds1224sGE79OK+62zS1atAQB6IKx+f2Fsziy75/yWilO79kNUEgd4PtK3bp+zrNEd443ZMiUWX3wpqR9EeltSOK2pLIkeoZ/3zvfiyptPIgkjiokYNOFtmxu+4Yn6sBuVxU+BNpeDB6aBdrPCWZgHKAeHBuQ3xhuEFX2xz6VzOlM3rwJd1uLa/kY//9WKud0R+4l35vCQAn9TbMaMDZ7Ng95kUVtTjQOcphY5xS/ow+kFdPuos5gRRoz0ae3P+EMPbf5u4Ha+kiElSISGNW+YmHBYto1QHJP7grb8b/DyDyH1F9NFVriCQqJ7Y1oqDZlqXzCvE
 YPttm0Ko
 EuZ3Jgz1EWj/zen+JhnhQ784ovs60WZn8NiBsX44NrGYwZeVks4WsnyOOlel3eFzwWXj4JTlpMPWyjOCAVjNwgEcrCfKa/wfImmCZckaXKUep97U/X1XQh+K/fIrMqtJ0BoXFFnV2up53V2Trkq0hQWpkdQQe6Kf7mC48BvXJik1yxwGOf3LW3tTwpIPs1mkv/rkk1WmZunmSEf9F+1rkORoxXlwLHAey/LxMuNLJlu14VwBVtYlCQOAk9knFFxF2nzls8aJxkT+u5erIcqYjzGlcS3ZzS3nnMMAqLu9TAuwODbNItu3Qmr1EUdl4AMa9/hokw0JZ/tY3MHlW3u6H/Jeau3DKxQfCWH91UMuzpz5FjNCuKGd8eYnjbRldmz1hhBaSsUwC30y4jDGds2WfEjFUcufFnYSsEIq8zSLlBYwngInCQpHDG10BgSObKc2cqByTCgWdOHloPcW1/brD801iI7y93TMO22mN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:03:18 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/shmem: commit message cites unresolvable commit SHA
>   7ed825f0f766

true, I'll redo that.

