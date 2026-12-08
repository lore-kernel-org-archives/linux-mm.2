Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79C9C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xt+gHgvQ
Received: by kanga.kvack.org (Postfix)
	id ADA546B05B3; Tue,  8 Dec 2026 07:57:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8BA36B05B4; Tue,  8 Dec 2026 07:57:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97AA96B05B5; Tue,  8 Dec 2026 07:57:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 72BDF6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:57:23 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 66DDEC0AF3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:57:22 +0000 (UTC)
X-FDA: 85520816724.18.743C095
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 859668000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:57:20 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xt+gHgvQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796734640;
	b=QrnGF9NRJ6SDibbXzvHNsKA6O5R3vsh4ML5DYGaXADGRCuenxDNwV0/CLK6QYgn75KWUxN
	9iu+Kaj46mlrJmDSMqZNdrhPX5bv0Rw4RgPrej2NbQalQNYzq/ILrT03nuZFYylX3LJxxV
	IVPbu7oIVcPJ4tEMEDLcN7uoszaFk50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796734640;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dw6jxLyWLk8ND8iVuhV4L5hfXThKA0g76PAcMC3UX5E=;
	b=dMPBb3G69rqBfAzFPb59ZMBrAATP27pY4YWemyOmxVAOiAFMeyiu9/PKuRUk7Zf86vzYak
	U3Pf/rlhh6rn68fnh36IwpFpV7YN37ou7K5X1PJpedxTHDMBLPP/R8ktFARf8gz+Jx3xiV
	h7Tg6eBZYHe+tDtM727Rh/Ir0HRhHPk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xt+gHgvQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90F3E44EF9;
	Tue,  8 Dec 2026 12:57:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC601F0092B;
	Tue,  8 Dec 2026 12:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734639;
	bh=Dw6jxLyWLk8ND8iVuhV4L5hfXThKA0g76PAcMC3UX5E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Xt+gHgvQ5/piNd4AmL28g8QcD9FCxulIVkbyQryZ0xN5U9hJ2wWyi0NInX8SngRJr
	 4YtQF/gQZXiQ/m16gxtaWWhNvNN7Luq1N9j2T0NlbqMNCI3GNqONaDrFj1wnfUcrCB
	 F6wRtT5G3GGObcBJLT1PSO+VfEp+Dp8nDa6p+WdfETO1XxxFNDkwTYBUvnJK6XoguI
	 cbgsLqD1N+NiIbnWfGtbFhlsCJw+nlx1GWvvFODCRtCX6IFesHdWjzMuIQWVS/3bM1
	 BtRKZexk4PDQaZvpuVXAOU8gf3QT8qDTbn31tG75Cf12lpHfX+8N/FIimCnrqH103K
	 ClhZTe0jXQxnQ==
Message-ID: <0e005a2a-8413-4ee7-84b1-fc6f1ace45ed@kernel.org>
Date: Tue, 8 Dec 2026 13:57:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 22/35] mm/hugetlb: serialize private faults with
 truncation
To: David Carlier <devnexen@gmail.com>
Cc: muchun.song@linux.dev, osalvador@kernel.org, akpm@linux-foundation.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
 <20261204173314.142518-1-devnexen@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204173314.142518-1-devnexen@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fkktadj9tprxywhkrtygy93n9mnyt639
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 859668000F
X-HE-Tag: 1796734640-928685
X-HE-Meta: U2FsdGVkX1/Z/TTGikZj3tQXyNZrsr3bMserjkcYJhtopHZP9Bynsno58JJvaYAzCAFmM4Hs+pWzieSePXc2+FGcrxofc+Ho1QrurVqNnv91DXkVnj4RdfVBhwg6Brg9BkrQHGRuSiEqBGBKGuEa97FyAHFu5JXSY7tTBTq8MyYFZPg5ibKjGBVjTr5PyLUhNnozN9NmD0/YD5taar68d9PwUFBau39U1Xhr/YD8z8Tti80bnjwJAOypQC+eSjoQ7l+/sO/zMs5DTyWPYVquO0rQJ6vrZni0ORzXqYI8s8mxmNS7MAxu9UeqOtZxf4suFdb8ZE0QJdXRuqvH41b3V3knxjUhnZ8PfvXFPaUhIxRkHpJI5j/NuQVFigkkQCcmlLsUn4caGMJslJ+vFLjdiLJCoaOm3QC/23SsHGjHkssa3Hu6N2QvOrKM+3bfmcDUbUUCwRIw+uHp9oOIv0CIM6OtmbI/lFOZFEkjWD19rsAjgaGU1fe1G5pDQ4pgOChgN8gsHetz/OQJ+h4WpMr+dCz3PHC6DPb6XxTJP0r6H/AWJxSZQlmaS2ghpCYRR2K2wP1+ci8xNNsDyq9mHCDIhCtet4yH1NND1SeXBtdDuDr1+e/NiqVMrKHNSTiJOyG3cSTiEtzI64Tx63YjrifcqpkXZgVuAynkijAHzfn8VbP7MbwqvKSm2SsqNy92l6RhotBKvFlltVxJITsIfa4ot73qOY3Nnq1Qtl59ukwufcb/h+4j+duj9LjcbacSmu6vLwz33HH/S3sIrjoWWa43+wzuGulUTj9Gmf0VVXQmEKcAQXYDiIX8qMF9WvP8C/Di4HM0jXGo7w0o8kTzrpSI2NadohiVv2gII2h53SKWk0PfV2iE6lFAKkmv/8WtHijwrEFzpqpP5KAPFVwPWZ0MR5jq0Hec4ZuY8T7HaaEklfp1rLSO8BCQgF0z233DkH/bv7kTcwGWPDXWnA8tbDj
 mXU/Mpei
 zT8/PU6zsNyZU9agY5Yv9n1phRsBsbIbwjS8uwpYmJ+CToUxh4sEi8cmu4BA4+X4MJbGjoBTxxnomDBg0Rm8+a/LzmRt12FV/E4vuZoajqkmAG0dT97pVn4pVEDh/XWgtnfy0JU4unY4Tgf6oFIULLxHPtQNk0yxlVT2C1SKYbIQ+GtUjoyFOV+zN5vUXP/kjmx/IFsghAWQIz/pXAFewo0SwNRhDf3kFzEZEIIL5Vj18IXyLB6iUS2OuKD3RSgqgc9VzKU8jfIYymvRhDZ10H5DONgj6UlE8GmnwGMt8ujfX4Otc0O55gSt4ZbG11PprcRtDmWzLq3qSvL3fMvOjqmbx0RMrSpapGvpqCceUt6hmx4C1Kr2j80wjCr7k6RygKhu1tUmQPIoWHq89OuBu0FJ5/JMTXXMavSli9wQ7ZfXZCQ7rZq2SylkFFIbVS/71mI+CqP7Fkoja88m56MCx8Rsy8brRszgE5rzF1Nozd6PiRsk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 18:33, David Carlier wrote:
> Hi David,
> 
> What about the case where a page cache folio already exists? For a write
> fault in a MAP_PRIVATE VMA, hugetlb_no_page() maps it and calls
> hugetlb_wp() without the invalidate lock or an EOF recheck. If truncation
> runs after the lookup, the folio is found unmapped afterwards and the anon
> copy stays mapped beyond EOF.
> 
> Taking the invalidate lock before filemap_lock_hugetlb_folio() for private
> mappings would cover it, what do you think?

yes, and probably we should use the same mechanism to fix #21.

-- 
Cheers,

David

