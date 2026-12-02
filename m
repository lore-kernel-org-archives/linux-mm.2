Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A56E1606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRXarSXi
Received: by kanga.kvack.org (Postfix)
	id 7C1146B05B9; Wed,  2 Dec 2026 11:34:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 772156B05C8; Wed,  2 Dec 2026 11:34:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AE536B0619; Wed,  2 Dec 2026 11:34:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 516EF6B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:34:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D72D2803B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:34:17 +0000 (UTC)
X-FDA: 85499590554.16.F6F7DD4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 27F5F140007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:34:15 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PRXarSXi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229256;
	b=DPuEROYbccMCLpxmfzdCA4H94fBZjmpFameTW8kdIOtF6B8jRcakT1Ny60CWuRrrvMc0rS
	A6EIAjwDhvJqLDc/fqv8lKHOxmoxYbsEy7q2HhKKTThplKQnW1mYDxf1XIhzf+ZZKQ6kPs
	r/aPSgpTFjICp6SYQkWR3fbERDTlLeE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sDZ+qeVwhSDf2zfMIXGPKor00aqWOd0FaNfGLyQ7JNg=;
	b=lXcxf1OBg5auL1HQDF5B6GeuCrbFVjLQ37PYIoOacFBVzhUj2lHcW9Muiv8Yom+GiwStzF
	1JpG45zJu2VyBCYVkaETSWb6lNkyBNhC8z5sVE1A4WXjQv8KqOnmIaMHKt6HThVPeBJIze
	xAewtrtttkTiT0DR3IodiK+gcorgTeY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PRXarSXi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE9BC61265;
	Wed,  2 Dec 2026 16:34:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D76B1F00893;
	Wed,  2 Dec 2026 16:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229255;
	bh=sDZ+qeVwhSDf2zfMIXGPKor00aqWOd0FaNfGLyQ7JNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PRXarSXirfERhmHBoqLRKJ96WqMxcsYzfceUGbIviMMVnRoF6AIZBiBkZhq7o0qMn
	 GkGnVXE3W5foVnllXoTJCBjWbUHuPnHpHnqvcUlhwdKwHLsppY0KBZQdPjG5/fGaC2
	 7LlrMQomL6pQ5q0L8OrlILuZb2ygCdjffLnkwmujOlnbroM35alethxwq6UruIl1oS
	 sTsvssvAh2q9i3KJLra6enz4XInpfFcuMKsqpCWcSJ4WPpiXXNc2UIvPtT+j3IWCCb
	 Jhlz4xSMYdT3Dxik3G2z8aW15Ortv7B1i3CrTxyK73DuI+Pi3U67XuOlFZG/BOKgxc
	 GABvNxM5O3IIw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel-team@meta.com,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org,
	stable@vger.kernel.orG
Subject: Re: [PATCH v2 0/4] slab AI fixes
Date: Wed,  2 Dec 2026 16:34:09 +0000
Message-ID: <179622917029.4001125.17453149993917883374.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xapht1ohs8z3gbsqx4hawtmr79kf7a85
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 27F5F140007
X-HE-Tag: 1796229255-446627
X-HE-Meta: U2FsdGVkX1+bFVeFTN584PqWIf3UfSaWFeqnel1dm1X6N73IViGDKexm9baKkbTcBs6plr0o582KpVqh0uxAoHSjJ7LH7oSwPaVR67pCvRzC3haHHbx5bQHsZ96ZSga5901SrdovpnvDM+C02YXT2Xo8uaUbEqfEd2nqkI/iFHuSozdBReiGk8aQAeOW2prtrrvIP9KDWFcE+H37mAomlwV8y/eTXbD2JvdjYXuVaiqG25/LJz/o5lD0aTKk+kzcxgNu5EK3OkpANT5sE0qYkrslHwS998D3qbh8DTiRSjsUtxpfRjErf+FJV2kvDvWKDMyuhLxChMu8nxoUuTQjBPFLatpJjzBZvusk/T7+LMFQKlXedfau0ElS4QVwuVsn/4itbBVNROHB0SJuSk5wSksVaZIMYQN2erdF3fydMYQdra8yMS5LrWT4bFOInDTZKTPbsZSORNRCjt6VNR2qsxxIuj7JKfHBu6L2Wl/urr7D5sWASq7Z/qeGOhM+Mlc/E7ghWD/l4+1XfGDWOT3inI27lheDBoXYoOhyqzxhS/6xwLfXpabIhNGKaLNkBisbQf4kA/w827yqwxPF/2Bf72e54huto5RHqzN236KkbL3O5E9WyHpg85n2Hgl4tncubLxvwyLRj39ySdUTFnSnAN/vmmjzNK3UISsGDLftsqD0OvyGyUko9lVY6SOb7BaMCJj9xR3Dgy5Rk7VJcNdAZ15WE3SU/7t8uCSNcENVVggBc0O4488mbt3WjRHCkP63XBqFZzm0fBX6+9PAkqObwwEUTs9qo5hHyi44Bff3xhDRxHv/Vod/FK7AVG8xEPLXTyIr3q+syTQRxe6Yw02DkVR4ZBBPYipKZsUNh0KouXFyDIkqYxHFV6IJSHPjXqb58br1QPXq550nrCyhAmJTG2ygBFxhe1owlr0sdnzKKZVV0QAVqodxwh05X1qiLV0mAlZHFNGIBT6WJl9QvSV
 P7c5eaoq
 0peqQyCvCqkgoylUgipihR3Hs0/hqU8tiy2OxK8Ncln3lZrmxl5ZM/JCdRoT1H/oBxCYEnD1otk2pXUi3Nh0dpBMuMkmTdMd/Wg7OxjH04McjIzrc1PuzIVr+RmnAd6OGWLMhKx4Rv2+XEpy/zeqpUm/7bzBGpL+QzyhAD375GgHE6nYEUnHNI47yuNZFlaHNOn69RmM4ouRaLj5aj4j5EbVYPNDqzJcFgbj9RoEZMVVzqWT1uGUczcM1pkQt7zuOY3GjlSlbvKR3l9kbt3IDVb1Vq3T+GLd8QG6Br1DvZ5Fr1SPATodHcm5CWGZleU6atJx2HcKTtGL0YYRUSh+nNyIHJQkN2+XJHanHPZoYrbCZbXOBC5zoPJKDdA3QrTfEB7uDzA/uyE2TXJQ3998fjFQkkqIUIQdNmgYLiL1mbyB33q9e+4iFujKdXBlcTNfqGf6UTBJD9qMeRTv4mG8ZXt69Fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 19:16:01 +0100, Vlastimil Babka (SUSE) wrote:
> A bunch of fixes that are marked for stable but not really urgent, based
> on patches from Chris Mason, dispatched to slab maintainers by David.
> 
> This batch is based on (and intended for) slab/for-7.5/misc
> 
> Two fixes for sheaf refill with __GFP_NOFAIL allocations and sheaf
> preallocation. Those I've rewritten completely compared to the original
> proposals. May improve slab behavior a bit under low memory conditions.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/4] mm/slab: drop __GFP_NOFAIL when refilling sheaves
      commit: 7226265425e7662dfdfc6b452fd939a1b7ea037a
[2/4] mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
      commit: 73eccf8075ca5391a596d5aa44de9cf80fe83644
[3/4] mm/slab: keep caches that drop debug flags unmergeable
      commit: 44afe4bbf49e7634319db6eccdd36245bcddb32b
[4/4] mm/slab: clear stale layout values in calculate_sizes()
      commit: 4e0c97438c4379ce2bef5388ee600dc3f88e4e9d

In patch 2 I fixed two typos

Cc: stable@vger.kernel.orG -> Cc: stable@vger.kernel.org

and

__GFP_NOMEMALOC -> __GFP_NOMEMALLOC

-- 
Cheers,
Harry / Hyeonggon


