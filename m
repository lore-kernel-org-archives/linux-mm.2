Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68DB2606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=quMf68ff
Received: by kanga.kvack.org (Postfix)
	id 433E66B00EF; Mon, 14 Dec 2026 03:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40CEB6B05BD; Mon, 14 Dec 2026 03:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 348C96B05BE; Mon, 14 Dec 2026 03:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0E1806B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:33:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4AC45A02AA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:10 +0000 (UTC)
X-FDA: 85541923740.06.437595C
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf09.hostedemail.com (Postfix) with ESMTP id 671BB140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=quMf68ff;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237188;
	b=Aps5sSVXVXq7/9IGTBAPASBLqexJd9APLMVgnvjxqfI7Gvt7+LqZek+QAX9SCtrsTC7i8C
	I2EvrSb/G2E66vJk2ZRWQcCtF6a2NMINtSFcevJe5yOIY7PpNfJJkecLykJALLpHgwfc1F
	hqXT72MI3/pwKx51PEAe2rKnbIP1/nI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
	b=Rh9mYa6j/ew0rFcsVqS/LMsxs38fZjisOnil1iWki+wo/mCcyFhfmkIPX+fNQi5K/o0hnB
	D/5jujZpwhdwxl47aYR1/r8XfvDGffoVVaWQzKqssWIhqRq/701nAPADY1aypbDspDC1QR
	zFtAw51+VvFcFWoeegFoCR6EF3cS6Fw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=quMf68ff;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so1814486f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237187; x=1797841987; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
        b=quMf68ffdANZZkD9r6FT+0reRxC3IZl0fSmm+pizkg9qxfcEqSAqLlV2DNdzabWTnb
         AuZ6Jjdqfei823cMbTlDZVjfcr/pPrTRteGvCyuXdbuSFA25JP2gMUA6WjFL18GJRylA
         /EkUP55rS65p8DRk5ojAILbZWh03RUlTINg7o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237187; x=1797841987;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
        b=XUmOAhSbKzkIP3/aBWq3gRFl8gI11KY5yModlzS0Sn39o/5yx0vLiMjT/Y7MZnFIYu
         IFP291sqcUuzr4ZGhJfSMi3m7bMM/jUOLDZAKV/ELiBIPxmmPvDMzOmB81qWe2vKNIrm
         7q2RfYG3Dn7f/VzMxIwovlHy60TPqbFxvi2YiG9Njd78D1eGi/DWPc3o11MgyqMumdGD
         wIFYnC0gZt2kSYnXrj8jq+sHgw9n8U68N3UNXU9fUQGumu2h+0dU3iAIN5P6ZZ0bt29L
         KaA/U68PiOMJWeiUcwgEDKGNj8p9h8ZRJMV1k1IGAyl6ob8Oal1xD6tWwUxi4032zYeA
         h57g==
X-Forwarded-Encrypted: i=1; AL+hErGJ+kBeqFvGT/xzkTrU4CHHi4J9rKJEiwJBW3kDGHlWhIfJpSZvf3PkY3A92yuc/bNGhzqkMp/YYA==@kvack.org
X-Gm-Message-State: AB4q+uEUF6R8+cXgyCSqYiWvbSUvetRrbG6U2Fr1ptesRsqEFN2hKq0c
	o+wqzIxOZNq3i++dbw5DJ2xwfMNjcpY7Csb7vGv9d9UG/DDvUOfBTh67NqgbFbIvp3A=
X-Gm-Gg: AZFdTZdR6VFSla8bVb6C58pQ+GfAE47Xn70f3mXS0ELzH7/NG5SkhJlLidOqOeVTRjJ
	SiQlah6TqOtatK/qypySbkJ4G9ItsBK3SzQROuANTubPrHGnPlV1EQk3t3Em+zyTJC11yBuTsNH
	NRlBVtrEhWGTIqfvP3C8gHF1bm+DxERoK6wqEghYP/uhbOgsAAips/PiuVhNFqEWfFMNr1vT5pq
	iSpSg0hw1+kTSX1mZSRBcmavqPXkUEDdRPuutDmcUUCy8TQOZuJ5sR1n9Jg3L3HHREauUDCJbKK
	NVaNbcqIx2iw7yoSlKqSTT039aCbktq/Bmr22B+122HXyaOQzaTKMMOPk97WmnvoQxIa1i3owyM
	ujNs8rWYfyeod66V3uovhyeax53UDaaJQSBpoXqok8Fqw3dsAEiIywgDzlFNnV6D7UJIn50TgsG
	IdfzPlSBaINPHqI+1f6sATl5VHknHzw0pHnquXz726sOJr2kJRuNZ9mv/XizXrXpaDjLydbTKzR
	h0PKbyNfEmhdS4ob6X6vQpOn87j3rz0GehDU2/kEmDLsguChz/UIFv7lbuLwcJ9DP2uJ3rUP/0O
	Qs5fVT5MlnAasiL8n3VRPe6PYTu8PAbFtW6Va7rjyMbeARaFBDijo+jW8fOHU77V5nFvU15hOp5
	C8n+c5ORC9U5iswd8UfwcoMki4dQLkRu3FsHT7aD5jw3GQgD9yMrRXI59tY1h2c+Is6t7VppBI0
	EK5mMq5Nu+oEfi7+7lhULSccgNCxdMcTsH7N6A0Vl49bPjibOpdtbY27Jb2nQcJr5bBORuioGVN
	lC/
X-Received: by 2002:a05:6000:2502:b0:4e7:3a6c:906a with SMTP id ffacd0b85a97d-4e73a6c90cbmr3595349f8f.28.1797237186936;
        Mon, 14 Dec 2026 00:33:06 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm8546303f8f.10.2026.12.14.00.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:33:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:33:03 +0000
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, Sang-Heon Jeon <ekffu200098@gmail.com>,
 stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>,
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
Message-ID: <ax-pv95mSuQP7oBk@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: erobtzxj5gdgqon3dqb3d51trt9x59p6
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 671BB140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797237188-715866
X-HE-Meta: U2FsdGVkX19glRa85em9JnqOYw8k/L+9VtWfmhPjjBBD8H0L+C3RWolakLP0laE7juT33XoE5e5FtpAyrb9TvSp1VWDVtV6716UkY5aswQ0Y5iRR9cwQ3CdAYbzLn88I6boiGfmv6m5DXSnTe9mjWcSyKSvVWJh8wXCOtuigOVxwRZ589dKaWeHwNzUpMwb/xRIHeDWnt6r9/eWWAhNeKR5IGm16t3c8KLQz1PvrXFydWrxx/VyqBgc1/tROC4GoCwsQXptfMQ+88SM6O+RacCuPYWeGTnckzfTXQvkcMI9FWx+bgy+YawdpU2CEt02xCaMWwGfIa+KyMMHNkWAOb5oWLcZy1xEIBlzHlSl9qz+hIbt1+4dsMdYyHyph3FfQRpiWSDl5aoM7iMUCq7Sb2e0DHAiyeV6NLNEE2EGXsJjpayiopwWYp31wyr+gQyse9OEV+W9ckRNzvZZnOGzP59R8xTGZYfdFl1kEDYcFjCacouDb6xd9LycRf+7e+8+qld4ye//pE3hW1GC2E2vzaSb3VSn3dL+gO7WXM//+fBMHK583oYLW2KiMmN1rmpD+OUODVZ/1na6B2mWMDhpnlHcz+HsNExJvNyH6NRs4VhlsJpdIujqwhz7PzkV5rRoJocWHgr/sO/MeEn6/A3tBa+AWZK/CHtU8479OomKM2rOBfwfvNwBnnjWWZz+q7+kpXJngWL8C7/EXyKNez8/r/nAKcODeT1MzNIRC/BU+ZMW6HZwQqOz87i/7Oo8sFPqVwdpDK4akm2p8nzQWhQZX2ib14tnqaawuf7NGptw+yGTNT9vmm5wb1CQPNukoIq2cLQpUu0VcWwavpIGw1b/5X3f/0ed097oqH84uxevfxaSxtZR59CxtJ0jHp2fVnMFRruo3Q8rXO5v16ksciovJ1bi4jifAG4e1B3BB3NnTXyxKSplovfynDifZGWn/rsBoxFQ6UBilgUEbKW5yYld
 QmUTWEei
 5XLcddSKBiJGNiE68M7U9f5G247ttMX8NyyWaZWq3r66pqtoWYpx3PUuMyM2pSho91tzYQSzd5M9WwQF7CKpTjCc/NTffiqkTTLFeFlQNBkaQdpA0TbEBA+RjVHuWc9Obf1sdZRk+Q4YjyumTOGgBa+0uw5f5zCmyxWz1sGy5NfafRDLWHQw5TSGi8ttydXXxd7U+74SMFgqGFpRD5S4pJMp2nMvh2UBk6efgByNl79QtoHlToQGbX1J722+UNd2ewqA3EJ/d1pxDjS2j9eQLf/ntVcGpRPJWsnXDQQDL2zx9Y9e6irNQgo2Zk3QiFwyN/r4Wx2qiwBBAJToMAELYJ4vWi0Q2c6dVVqk6kI9VUFAnZyTta7U63KQGN4TdppM+IC3dZWv0MQtezv6ADm+7Ldly+UBAXIvbKJVfUTg5gIwpt8cHlwkGC3ukkZtiqQZ5K211LD8kBpeOOGubZyTE/PikwVMQ31k1vL3kssRaBwZqUVpl2kOCt646DIxKUG1WG1TGIt2tMGX7+8CF1iA6qufXqBCXwiEC0J+fHGKJO1LQaot5+Ix0Dsxjz9hbgXllDOsONkX1ZCmVXPnmDrA7S0FmyXKTDJvW92CpkXnu20gT1K6w9hDZOgrsqZe1l7eknMHO18ftt2nSie0xX+Psk6Ggt/TUgLHkpQJqfuF8DumCn9Ii31SxtFk8o9q9/ZlH7GfutPgJ0Rjx1zos8g1I5LTnIQ+isFMxCLn+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry, Sang-Heon,

Thanks, I've reproduced this and have verified that this patch fixes it. So
feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris

