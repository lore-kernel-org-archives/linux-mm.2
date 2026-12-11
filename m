Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2B8B606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=erQ1ZpuZ
Received: by kanga.kvack.org (Postfix)
	id A75386B065D; Fri, 11 Dec 2026 02:15:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A26226B065F; Fri, 11 Dec 2026 02:15:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EE0B6B0660; Fri, 11 Dec 2026 02:15:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 624BD6B065D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:15:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CFD4280905
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:15:00 +0000 (UTC)
X-FDA: 85530840360.19.C26A19D
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	by imf18.hostedemail.com (Postfix) with ESMTP id 898FC1C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:14:58 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=erQ1ZpuZ;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of jgross@suse.com designates 209.85.208.52 as permitted sender) smtp.mailfrom=jgross@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973299;
	b=GV11TJpyrfDoPz15KC0dvDZ0DWNs95beqpc2q0wrBu51vV4QLUrsZsvqaweYLEdKGk8fNq
	R4BxxX5VJEWoU6LHsP7emOyA9XbEyRXuHeLX5aG28VJ0e1/JQbYu1wtWSMbwXV6pIPW0eY
	oep+LiCsbukHq2YSDyKSztJWQvnkB4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
	b=5uvbrO195PY59jq6YsG/86HRwodxUI4Ne6tC61SwprWZ0D53fhIJhJFZEAzfvZF1aLPEIQ
	zyuOBrXXRI4YqfFPa4EP7P1oJnRBRStlIIToQ9FMSYxvLLxPqeaiAbJ6oy/vQnskGRf1YU
	bCWxPJaiibsxgDTHRuZ0XWTWyMbzbqc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=erQ1ZpuZ;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of jgross@suse.com designates 209.85.208.52 as permitted sender) smtp.mailfrom=jgross@suse.com
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso706902a12.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796973297; x=1797578097; darn=kvack.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
        b=erQ1ZpuZ2y598fmmMu7sbqMP0gUCR+MJn1hB0DXFu1KP7Ty++WYbCG3n9Mfrd7JQGm
         xLtKIHidSfj3GJKGWU6k+QwrvlRCj+a0ll7jzgCHC7AoJWO4c0/Uoa03QdTklCGV0Z/5
         jjgPVPqGOMKmkWiBL8vPurxbeDX478SrOpzgPzAxcOxF4p9Om9hPUDD98fKOWmlL8Yyg
         I7xZzbxCHzxzV4kmWMgro14hAoYSa7VjTUyUhZrBmmmZU2e5bgwUC8fHMOUd8TIwxpyq
         A2SMAFWJId7OkKqyhNjPqre++FY9j8pBbeAlA9kLo6RAunSMlBRrKDjGN2uwAZ7BRy/f
         vxcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973297; x=1797578097;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
        b=nXCSUJ1NSPqE3XbPlEKP1yYUioOen8eIL4bTDu/Lbr2QpqBqn8K+62zhleb8s5rjAe
         gZ7+uQEZNckKF+FAhWu4jnu01JRC11F3UW0fVLvIjeUVwlcLR0WpE4onXG6jeH7zTOnt
         /QPWh7/Zuo3QuCLlzp1kxlTxy2v0fkNWA/w6mrgspCKTGzo+f89bMCg+fhq7zvA3EzGK
         s7wYeSTBS2k10ouFbbDH+vXdA1cFqmRAfDh5/wtdSlkfi6UXwlFKXx1c/Q/NuP/jmMfA
         hSSykjg6ZIC41rNJm3dufC1Es87+ZLTgU33Ysubfxsw/sEPE1DRWVaqiQCoePuvBXLxf
         hSuA==
X-Forwarded-Encrypted: i=1; AL+hErF5qGs6jg4hlESxWBizBhQkZ42KZ9GXZU8scOeORS5mOhuD+7F5219F2n4UKpFeJzKVSENgYMYhpA==@kvack.org
X-Gm-Message-State: AB4q+uE2/c4JUcie5yQiLaV8ScG5oAkuQLpMxpFWPxlf28aZkpln9YlW
	/4WmdWP5h9pTfhOk/lOqORBXHvUuJO2KEqnSKikH4bZuxkZU+8FiVOaB1e3ty9oZYJY=
X-Gm-Gg: AZFdTZcLa/iHNodzGJUXxXy1yHlChbBEF4eTBGof6NlgcTS15pWU7fOcjJ4SXjhVFe0
	pl9ZA9vJ+aHyHfW5PplYJ0tgcj503LiI1V6y4cnlTXV98Zu+BaMYhEWilV3doxn4pfDlCVpo9gJ
	02xe01av5T50XXuax5MPHwHsoVDbnY+JkArta7ehzlYMou0RVPRgMFM5iMPqU0vlkwnQBSX/dZy
	TFczroBr7urUOvIpfmgmS0UGlggGiZ8AiY2km3gmAexNcIcBb1qi6s9095q5jM1rA9gfci9OJvN
	Atcb4GVZNBtzOi1Ku6KSEzYQ9Hra8FOp1Q0MwpFRnPuiqitWWMTLN/9VmPTN+3Yp8WdRP1LvH/y
	bT2MfaT+a5DjZIr5E4FzQOBlznHVS4k6Mc9A4ybFIlKIxNZ9wiY6n30wjqGh7AjwZcg084txkOz
	XE6C9EBm38V543Csen5FTl2CN31djcvJigp40Zvd+OYrGLuqn09i+DAsOKMyiJKZVL1vI0/scal
	NkDE+XhDvNFwJxaB3Z1I9BTn/W+Sp0mS9W0RNgLBkR4ScxqwQHPAC97sSf7VcV2xc8uHKHc2mEw
	qFEZknLWc5UA/B2lVv5IsAx4j0F6CYPK/ufSL/RWDYl7/6D68padnq4cLIkx7u8JiWhVEMQSTR7
	JVFMA1W6aGhvw7JUHPaMQNDaZgpKfLtEQ0qaoISfPJ96jqAVqUIo=
X-Received: by 2002:a17:906:7306:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c55d1192dbamr110802366b.44.1796973296942;
        Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm50837466b.44.2026.12.10.23.14.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261211070223.GB27360@lst.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Zm2XGXq1ZXg099U4h3Znvei4"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 898FC1C0004
X-Stat-Signature: tgkyt5toiyw7n94urh4nqg5o34g4bkpo
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796973298-152641
X-HE-Meta: U2FsdGVkX19vBYRrt/nM/7WZBPT0zwEIM7x3rY0whZlhHV+LeRn8MYwwOp3Gmpgr+u8SGUlicf80rRLWnt2Qyp3U4fs5AwwRwSMhjuH8CwtWBmX02lw5KoaMkBTkCLzt7DvydkQhuAOxH/jJn7oLoApSbIa4P4QIjCLtWbLk7dBOVSDPLBXdkCcaO9zK2GpGsG15zWeFnGl0J9HLY/FKauiG1NesKwGwWj7cATgcOnrjLsgNU/HnjAZ/hCCcqTm9Lsiy0xPWKe/5wvinOw1X7ASP7tZ2KR7z2qi6rj/EZrvpHUYGbP5jACmEt9udrRoHO+W4ONyItj08ojiyZyhwRgqPFMcN+e9HFRg66L1CR3pOTRIIHNkrAzvmfOxl1KH5Mz+g9Wo2jcUO+q1u2oTH5x360B1R/8iWj3mJ0cmXG6Ss6DbVZuvPlH9oWszjp9Ye/0aby1dqe0dNFd4B6IHzMfdEAIrHMMzjyyN73ybi6oEhaQjz3wTJuHhjR3e0AgxFNcIdNopYB/AuldMq3BCA4lkjI/UaL1QlUmKBOUzoW67+EmpXHBckPkgKIfRFCG/5npuVxNnPgzoj3kIY3OUp5KGFmNM6Bolm78fNPVx1PRac7+JGm4WizxNupvcyT05bCk5FH+c4Zp7cyssSkxdEOFZ0UzKfsxbdNHkIU/3V3STaEQKjy7acrv7fLyeBVbalK04S64sRaTzQRD8phbYYtHu1EX2cUHJEib7f1iHM3Jpej+vKfkLDda72njVOUfWqR9IL9yGZgSjmw2lMeNRY056dBad5rouQKRp/oGgp9YpP6a75oQjgDESb9LeZZNd9RFXHurgGOnfCE6gbRQ3xlGX5SW5mXodUxa0R69/uNppckz7+9aI0ylmShQCYeHwR/mhu774qUZlMJwt9KIhJe8+1HyQ6gYTkHMoLkkzWiilQB2G2YS0oeieMAMt5ZcEIFktOftN+wUEiMl2kBNO
 dc/r/sC6
 6tOqXuWqvqBKWyxHd7l2m0MMMeqcSYP4y83FrG+DGhZCIw+FK1JRX5ZRpeI1heOcwuemX5mTrf4RdFnb2LNmnvlajrgt4AVCZqymKhaW085Hu8JdCyTvW6xw0PIv3BJMPfzYNut9KkeBbQtEa+FoMK3hzszJgoury1SexBsUKGOjVU+hpRcCrkMWNWxcmJqaFYuf+xyw9R094/zxh72kSxyyzbP1Vi5MV9k0b/6cN2KPc7xf/C0d4Ns8qUKRvUjQwnBrCkw73By7LaVdA7zfhiDbbzK8Fjcgt3qwz0KDxJM6t9TLugnh6XA6wyo3tS3/w/vjPXqYux4JHEjIDTvaUVJPyCs36XPz4Zz45B5aY0yhDTIDs8qwHN+Jwom4FTMyqrSMAaMT2WqSdgSmYfuSzxKD7buq6+wX1keCYwZxetpgPOJbEkhSr+iJm7juXQyyP3v+jxy1VEn05lnueWer7BFKZSKxkf2KLa8KKqiMGMNU5+YAAzUTroaFZP+rmFppRLzcfkX9xNUTC7Tp3MWhJUbuRCoPILo9leM6PrqEqg+5vfMnpMZ6ZUF+83VXAb9yYnwQVLz48ra/IN5FNe/LdC+4U8g1nG2Jcw3sDP73FvNWd9lin/SMXPruIF3vzBeDwrZTWz+lqS0T5L5b3DpecRU904KUYHDR+bEbY2x/u2JugAXfRN+g+NQkTBrEkQZnl7SRXREaN1eonDAujYRWa8CYUr5+f2cYuhcI+v5JpnUz07GcYV78+DLzEm9oFPiQ9+qxsdwOFkWbejW4m7uH1SKNwKKvFWxN1g4inWGFJ6Ld45RhzqNdGhUKA+zI/C/Tf9qjiGaEUiLssAZ+9MViHNPJA3MhM8e6vo8LvK2JK5g9PTrK9T0TaahM+PvPxAcl97K3Z1PGiMGFpGcC1W6afhg3T9LIRyUBSpuza/xmcSTkhafgwL3zMyBwvGLNctB9jH9Rr8h1nsDojd3dvSyWZZlF4Q0OJ
 zb7fs4wh
 im7ytb7lcR8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: multipart/mixed; boundary="------------yvnf7yWgKl4sp80mRAJtBgLt";
 protected-headers="v1"; hp="clear"
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261211070223.GB27360@lst.de>

--------------yvnf7yWgKl4sp80mRAJtBgLt
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTEuMTIuMjYgMDg6MDIsIENocmlzdG9waCBIZWxsd2lnIHdyb3RlOg0KPiBPbiBUaHUs
IERlYyAxMCwgMjAyNiBhdCAxMTozODoxMFBNIC0wNTAwLCBDaHJpcyBEb3duIHdyb3RlOg0K
Pj4gYXBwbHlfdG9fcGFnZV9yYW5nZSgpIGxldHMgYSBkcml2ZXIgd3JpdGUgdXNlciBQVEVz
IGRpcmVjdGx5IHdpdGhvdXQgYW55DQo+PiBvZiB0aGUgY2hlY2tzIHdoaWNoIHZtZl9pbnNl
cnRfcGZuKCkgYW5kIGZyaWVuZHMgZG8uIERyaXZlcnMgc2hvdWxkDQo+PiBhYnNvbHV0ZWx5
IG5vdCBiZSAoYWIpdXNpbmcgaXQuDQo+Pg0KPj4gVW5leHBvcnRpbmcgaXQgbmVlZHMgbG9u
Z2VyIHRlcm0gZGlzY3Vzc2lvbiBhYm91dCB3aGF0IHRvIGRvIHdpdGggaTkxNSwNCj4+IGdu
dGRldiwgYW5kIHByaXZjbWQsIGJ1dCBmb3Igbm93IGxldCdzIG1ha2Ugc3VyZSB0aGUgdHVt
b3VyIGNhbm5vdCBncm93DQo+PiBhbnkgZnVydGhlciBpbiB0aGUgaW50ZXJpbS4NCj4gDQo+
IFllYWg6DQo+IA0KPiBSZXZpZXdlZC1ieTogQ2hyaXN0b3BoIEhlbGx3aWcgPGhjaEBsc3Qu
ZGU+DQo+IA0KPiBJSVJDIHdoZW4gSSB0cmllZCB0byByZW1vdmUgaXQgb25seSBpOTE1IHVz
ZWQgaXQsIHNvIHRoZSB0d28gWGVuDQo+IGNhbGxlcnMgYWN0dWFsbHkgc3RhcnRlZCB1c2lu
ZyBpdCBkZXNwaXRlIHRoZSByZW1vdmFsIGF0dGVtcHQuICBTaWdoLg0KPiANCg0KeGVuLWdu
dGRldiBpcyB1c2luZyBpdCBzaW5jZSAyMDExIGFuZCB4ZW4tcHJpdmNtZCBzaW5jZSAyMDEz
Lg0KDQpJdCBzaG91bGQgYmUgcmF0aGVyIGVhc3kgdG8gbW92ZSBib3RoIHVzZSBjYXNlcyBp
bnRvIGJ1aWx0LWluIGNvZGUgaWYNCnRoYXQgaGVscHMuDQoNCg0KSnVlcmdlbg0K

--------------yvnf7yWgKl4sp80mRAJtBgLt--

--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsbou8FAwAAAAAACgkQsN6d1ii/Ey/Z
2wf+PyFtW2fx9A8wvke0v5eJwxZ9MaSSezqw8DoYu+Vv/xO48raDOqtSoOUddNyPwidXjVWipIat
po5HIIGpxR1ONeQDI14DmH0G3ecz6h/4jY/FaIwfiDZLRbChAT5JZBr8j9Dl1N1Y5rgEFZWwkVl3
xyTfpO49Cyu7P5C4XSbKUu+bdLAhFgzTjrelSqKvGuAZTkKMMxPqOM7lQ0d+noLL1+lBf07fvH0m
pM59spz2f5fSK1a+7XP2nXgcdRjOvoXSZLub5j5RRywlJjp3JGnLV4GMSclTTk9pmXgIuFJM/tdN
YUVhd3T+JO6ZsVPE6WD1eXVNrB6IC853XvYY7iqiBA==
=QNsn
-----END PGP SIGNATURE-----

--------------Zm2XGXq1ZXg099U4h3Znvei4--

