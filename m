Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC43D606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joyApA7Z
Received: by kanga.kvack.org (Postfix)
	id B3F8D6B05BF; Sun, 29 Nov 2026 05:25:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B17436B05C0; Sun, 29 Nov 2026 05:25:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2DAF6B05C1; Sun, 29 Nov 2026 05:25:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 78F4F6B05BF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:25:56 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0F44DC05E6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:25:56 +0000 (UTC)
X-FDA: 85487775912.16.1FA1B7C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 45037140009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:25:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=joyApA7Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947953;
	b=d07Ba208xt4XIvXQeFP3686DPXHv4Jh+12qryiXqBDVLzHwwLStkudADLZtD6BHi/ReyCR
	S4jgY0jSLDqNDFFhWrKlMZqi90AR3uH5xGYHlJqstzCZG6JNB+cub15Hslx3X7LaHgtmIN
	KvnB2+h4/UiGCjn1zfiPv2DH4zmGSpA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M6TIl5iyMkhI77xROKdcuot8n/0p6PGbL8Tth4YLIEw=;
	b=Du2IIWontLhFZpAAGgA5a/9Tbzb3OFVGLk+Ze7x/2BMQCUct23hiy+LwqxL43g9O5LAmVc
	AibkWj1SBdckQveLBFdJYij+pvKipdadKBShwxPowhgVZ2gdTmaqxyVV+i119Hb/rybdTo
	Rb8qA45RiQVTbrBWyrjxTFLGbQZVCZo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=joyApA7Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 62BDA42D8D;
	Sun, 29 Nov 2026 10:25:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A0A1F00897;
	Sun, 29 Nov 2026 10:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947952;
	bh=M6TIl5iyMkhI77xROKdcuot8n/0p6PGbL8Tth4YLIEw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=joyApA7Z28xB04IpygVyQqHh3/2M3I0ir2+iRmGiujENaIWHlsUFI+4eDP/cPmpu9
	 XpojpTkPUadPKxxvm+ryAn2go3rOYdJzcXP4w/SmG+XpFpA13Q9uZcAAt9LrJJgUQa
	 2IIF2SXIzFTPf69Sa5cBgz9IrLvLr1gfwPhyxmDIml2yJoDZAJWreELSsMQv7rECM9
	 QGoI3+MZfq6E3ILcvfLQe7BzRo6041xsfx0TOGoOL0Z9c32gI8knrLA2A7c8FeL4Pe
	 OwD6zYcopUOU7q1fa0N4zP/WYMVvZY76hTeefgZJxBHv22364i14TAZnYL4PufYoJZ
	 VHQY7n2VidQwA==
Message-ID: <3e3e3995-b6a0-4838-99ff-b63e80152c88@kernel.org>
Date: Sun, 29 Nov 2026 11:25:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/4] net: skbuff: limit folio refcount when copying
 skb frag references
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, sdf.kernel@gmail.com, willemb@google.com,
 horms@kernel.org, akpm@linux-foundation.org, kas@kernel.org,
 songliubraving@fb.com, hannes@cmpxchg.org, riel@surriel.com,
 willy@infradead.org, ncardwell@google.com, kuniyu@google.com,
 pfalcato@suse.de, cel@kernel.org, jlayton@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 stable@vger.kernel.org
References: <20261126-skb_refcount_overflow-v2-1-a6f600a5634a@kernel.org>
 <179581450836.3135.326843222571201832@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179581450836.3135.326843222571201832@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8eehyifmxssfh3b9axfsrabj6393hjhw
X-Rspamd-Queue-Id: 45037140009
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795947953-987676
X-HE-Meta: U2FsdGVkX1+rFwDXNGSmaVR/xEJwTK8h7M/MuBOR/ipVBmfK/6y0sUWAroet0JEONCJeCm78GzSB2EVnaqoil5PBHWcVrSJ0/WYG4uB+vOG1wLwJsTgaX7MYO+31fisbsNtwV67iu/ww4TisPBB060eTUFiEsiGFNROoKxV8vP22lqHJhjBd1u12wHoHHgGbrR+XNAH4c7ZqCnfOg7cZrPjWuJLULuMmw/Giut/whF98WBIMIQgU3z6gmhsOH1Rj6eGkTrY1VhHWYvJjkQtLFvYjq7U0Q49owExZmkiR2Q24NKtBn9x71mxQsaDxw3NlXcmipU1+os0vuQjWx+9zR+N+yeCJfBv8kxMrfwGhSuskX9bfybTnTnR8CAm4eBeKwmYOq8ZDsba6DwaTHpL3owTLqg4ixFHKOaF1ayAQdm6edxdsXQIjQ+uQNBwy3HYXiv+3ISUmgRSEm0ZJBgrsK4IyPMmxyQ5R98VilK6TPDSbY9C9EtI/rxCY/nAttEhrwtwFJZmHSkkg+k9fkDRcFJJPfKmsjkSE12WqLFtCXqZ6OJtz52wlaJdXiDw7FSfsRlLzlG7f//c1ZTRrxGWMB0OKnx2P/9/UqwhV83hxtWWKscU8ZrTB+mH4vyBHqzE4FP+Ip09wP3qfvNBM+z1JxzxIsIq+R1/qTTNrP51oOK0wFCEV77aGbMBIrggoayY13UALiXAjmF3JhIdHqR+CfwNCfqQLkqSP/Ix7HMMflv4m7+wBRRhPxu0MVYmcEYijcFdpMR4g/692hSCIOHIyVuUDxXImrQy+K4r5yZx8klgHXvnB2ZIJ1mFI1JZim35QoRkHW1HKqxPI3Gv1sC0AtpCm4zkd0fYnqT+/P2A0Mbj/qBkTJYhPUoF/zasc0Azt9tnpWBk3WEGdOIEnMD8VNE3sGMCfAnu5+oVkQZ28WJl0RxbocxtHJqxQHoBvIX9zwMuO/VzFv9NAfrko1pR
 2Ld6t0jD
 j8db3aqZttBboU9eADfBsgltpPtzeI3n8CH1KRhI7biL+kyaqDnf4G+4vlEdS022fYGUt5c0Dir613fr0dVXAsQReUtzHyQdFE4F7K5RhCkPa3Fov7Vo9uaX2jMpEdXhAW6CGBG+xx6NlpP4s9n79xHd0jcv8PhDyYFMWCHLKqY68ZTPSeUHitlfT0/5b2ZVdXhVFBWylHmUIq+xrMh+jBs/DL0oKxpsySPIAEg+DVEF4t2aeGvMrBXix1R+rrpTbHNArR4NrNJA2L2Q+k8zN/TLNVAuEkUnGsYz1kBNe1w1d1iHzOepRG/DMZ4TfiKdjOPTGFvQP2imMlSx/S5UucRQm5Xk0jgzc8wkF9hDid7O+VwPi++104M4myLCqEKye0E+8Mc34WaS5iwdKigoP5cP3FmLeBM5I3zrSlIvmsNntUOWhTAFaMdh3D4n3C3TFUPOO719N+rywJ+jT0CQlmYJ+RlJ3frj3BEofC7Z2ZcFGXABmmcgPIG5ASRUf2JAOwMLbqqXwj75VbpcLlv0xoWueSon6gbCS+mSouE35/xboLfPufEcA8nWeRTiodJHqiLu1OeJ7UsLBW763GXlQ4iz4c4VbTV9RuSyHUTKDsN6cAlB8zracLua6iA2CkNlyA6Wvn3HVVxZAEUs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 22:21, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] Concern: this commit converts only pskb_expand_head(),
>   __pskb_copy_fclone(), skb_zerocopy() and pskb_carve_inside_*() to the…
> 
> --
> 
> net: skbuff: limit folio refcount when copying skb frag references
> 
> This commit adds skb_frag_try_ref() and skb_frags_try_ref(). Both take
> frag page references with try_get_page(), so they refuse a new reference
> when the folio refcount is at its limit. The commit converts
> pskb_expand_head(), __pskb_copy_fclone(), skb_zerocopy() and
> pskb_carve_inside_*() to these helpers, and those functions now fail when
> a reference can't be taken.
> 
>> Let's introduce skb_frag_try_ref() and skb_frags_try_ref(), which use
>> try_get_page(), and use them in pskb_expand_head(), __pskb_copy_fclone(),
>> skb_zerocopy() and pskb_carve_inside_*(). All of these can already fail,
>> and their callers handle that.
> 
> [Severity: Low]
> This isn't a bug, but could the commit message mention the frag reference
> sites that still use plain skb_frag_ref() at this point in the series?

I won't be further delaying this patch series because of random minor thing the
AI nitpicks ;)

-- 
Cheers,

David

