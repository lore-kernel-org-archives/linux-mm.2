Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCCBC606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2tDYMse
Received: by kanga.kvack.org (Postfix)
	id 984D26B05B2; Fri,  4 Dec 2026 09:24:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9354A6B05B5; Fri,  4 Dec 2026 09:24:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 823766B05B6; Fri,  4 Dec 2026 09:24:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 68BDE6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:24:46 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 77353140401
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:24:45 +0000 (UTC)
X-FDA: 85506521730.01.5F8886B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id DCEA61C0010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:24:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O2tDYMse;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796394284;
	b=4swAz++1Z5n7sg+ne3y/2j//BEnOZiAHfblrIjJ8bmA4/Zbjdq7MczkaeuSl5dv2XfHPs8
	neTk/anw1bxsj2/x+uSvUUZ7SRe/Fx1FOkCoN6i5eHQ1TxT+rqezMHJ8kVNSWfj74agiJN
	qILwNh9vO/ZsilU6Hp+WP01frmM/TQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796394284;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MPbtNaYd7OQ9FDryj35qHWBRyw2zD00Uinc28ImTxiM=;
	b=dLMbW20edy4HFCrLvdIj+Fune1XXQwH6Ms6iwqJC95UNB8/iPwGH7/5HVeu8843tLJu1Lf
	QgGQniYPz5Mf5bXn9/PtBkBr1SIxymLdAqBjvue8YK+tjRnn9bK9/IeVNr6HGw/ytw8QVf
	DTAOphXzGcBMnp+SywUovVUmr8LkS+I=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O2tDYMse;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 551D960E67;
	Fri,  4 Dec 2026 14:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1CC1F00897;
	Fri,  4 Dec 2026 14:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394283;
	bh=MPbtNaYd7OQ9FDryj35qHWBRyw2zD00Uinc28ImTxiM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O2tDYMseI6P+R9OKODr1AKPdU/No7RSJ+TMCvqwitLhYykrk7ixRGxaL98KSrjmEI
	 KiRThOwIL1vvrX8sVRrR1reqQTv1Ootc4/5FGQJFHPqAGVv8Y55bBffwRc72MvqlZD
	 uQTys8xGgyhd8WUkM7OgGxG4A3f1i2w67MtqZ6N9kNX2+9ytAoeg0c+eVcgnb215xA
	 /M2Ho4FmVUvd1SfM1newruR80RgzZHP1cN/FyofZKSxd4FMwzleaRlb5DeaqtNJl6A
	 b5PPFHZsAWNDqeCUvMDf3bIA6YZEBl8oHvRr2BTxtz+cBxmSkE0od2V/Bj9SlnyrNF
	 gXfe48Ie9SU3Q==
Message-ID: <sashiko-outbox-249966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/swap: Don't warn if swap_cluster_alloc_table()
 failed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wang Wensheng" <wsw9603@163.com>, vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, ziy@nvidia.com, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, david@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261203142306.468748-2-wsw9603@163.com>
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-2-wsw9603@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:24:41 +0000
X-Rspamd-Queue-Id: DCEA61C0010
X-Stat-Signature: jmundjc1yuim9j1u1jycm7ttow5wb9ta
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796394283-728421
X-HE-Meta: U2FsdGVkX18EVsKNELNAOSvkygpcDpofVwn6XRElquknkVdKtyXeS1WtgT6K68j3C5ZSRKM+4UsPIBxMLUApMzIEPd+9vPiAw9y5zKrYI4xyaBjsnIr1HAPfKNL58PPhZwnS0ZICF+x2lL5L2LhohRapDyJi3pyXV9oxnblzlqAU81uPtPeft4/fDT/LlUp3iITNyQ8zfqBtPdk/h3onnnOpDoXz0riTja+2LlvLiwhkqgcHzyMnrcXL6IKptdaoBv4B/tP+od85O2QEt2t+X7VTZgkC7O0EktBl7Xf3PzXXX1MJiZOfkZoeGEQs1o2adz5TEZvn2stqQeFWqBA5FZ8Y4hxUL3zSHSRO+M8EqbWOLKaQahRJr9ActnIAN977S2Vvyjz4nSnMVJE/BKqaOYYM55BLjSkXMp5ILs3Cj+KEoBH+GHTKCczvXpZb/GaGS6krVt13/8tvBDeF5yNwW/zLkAihyS9jWm5aEeBodKPmAyLt6vY6g8lPfiojPdQPOetdPLy98rRFaiIkNLc916TTbg0X00Vy50dwnvP/r3nzGqTGNRVVuDzbl32GPqJcclpbzHJKVJ50uX0rqZ+yTJnemjRtQf+Ofht8SY+s9++n6tODDv1eF94oI5bFojXLuS/XKQn8k0gsPUokozhW1JdUrevL6XyDccSzfsGNsKpyQyJwSH/W398hum1LVOobpE2TqspXRx4L1nTTOaZCmrmEYwpFr5yRt9sarpsIJb9M5QH76X+MoeDLe86hL1JJMuWSQtmwlzrJd8hzVGOmTO+zWDttQw5dLvzCnFSyQdg9NayPM4OkGqgV4DpjGSZKyT9Q8Kd12ZGkKPYRQ39Jbh4WXUkR5WT1VzXuZalBegExLq0LIe/wPkEWKLmod2dH4GObbUjcHE6fHqrikUxeVN0XK4rYF7Gp+jv0lq/lxUihRMvM4Exb5qa6NOGPmW2mKxs66lEdXIV6vt2NA4H
 O3o3v+dh
 15pv1uLOujSCpiIEqzTGzrmqUgOXh5WOyeKYBlxYMUzbKMnBwp1TjrKH1zcXYet2jp984a2/it65Hl3qbP7DRecnfl3UKW6fvkS0odL3SGoGuI+dlW9Ozt6AUP8pxXoeckTOE0gIdk8wPPdJal0ktttatDHq5SB53OdHWmWU9e1ZwgpbR25Px4oBeFYYwb6xm21U0vVZ5QSkFLkc+KmKnNjB/OExFhCjSW/DmV50suAIFUXyW1/fQO/womKUBUJA/wiyRy0TxGWmra3kvBmYFtnHpmULFnBeUJTNo8WREL/nG3bdqvlGaZEl+TodrGIngp2++hyQBSyiszPmEsrHJRsXZn9Cf4N8EsXLfT5y7/2fzVgzl1wFz4pPh73TS07zVKuJ/AoazNqJdJP44ZeWoSOOIwzFMIEU4wBbFHUjrEbEuwZu5wRPvmkkaa1BXipiwP6mWK3Vb61iATu+0esm2txNNlkz3zdJFCkHpZ76TColWTpcFyDNOfXgp2/eIIP8ulOOdT2hokwN22ns0mvMqqLazV09FMH1BoHIC52Q+5b/INAiC8pw97Bxh22ruSrdS1IZ4gKY0VrZPImcHN1PR7agmYphmzUJsdmfXsTAAwfZvNuFweS0Q8QVup1JWioIKrBbFktZI+P+CgBFGerL/XbUa5s/LNt3CVlBJqrP6IPZkHCq60PmmS3OahZqjnNYXkRcitfCGY8Y6sEa5IT1Bu1q1mW+aPVzUaJeggdrfZFMrrMXASJTRhiq7dOqdqm/VVPLcAqf02OUX8NK+2eyJvkSWyml6Ai+ScWZPjuKOlJBOubzLsxzv2AMjdai/Wqw+HxWvGxdOaEUgT5M5ozeNH55lWIcBHwTdRpVghc1pKr528Ss=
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
- [Low] mm/swap: missing Fixes trailer for swap_cluster_populate()
  __GFP_NOWARN fix
--

commit 2e26a31cb136f701dcc091b15e0f56f717b977e0
Author: Wang Wensheng <wsw9603@163.com>

> mm/swap: Don't warn if swap_cluster_alloc_table() failed
>
> swap_cluster_alloc_table() is mostly used in the memory reclaim path
> and should not warn when memory allocation fails. The actual user may
> reclaim pagecache or slab to free up memory. Even if the user ultimately
> cannot obtain memory, it is more useful to issue the warning at the last
> possible point.
>
> Signed-off-by: Wang Wensheng <wsw9603@163.com>

[Severity: Low]
This fixes spurious allocation failure warnings from the sleeping
fallback in swap_cluster_populate() introduced when dynamic swap table
allocation was added.  Should this include a Fixes tag to help stable
backports track it?

  Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203142306.4687=
48-1-wsw9603@163.com?part=3D1

