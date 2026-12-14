Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A946606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxbIpxPR
Received: by kanga.kvack.org (Postfix)
	id 76E666B00EF; Mon, 14 Dec 2026 16:58:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71FD66B05B1; Mon, 14 Dec 2026 16:58:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 635616B05B4; Mon, 14 Dec 2026 16:58:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 375E46B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:58:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1B13DC058E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:22 +0000 (UTC)
X-FDA: 85543952844.27.57C1E5A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 46FEB18000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:20 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jxbIpxPR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797285500;
	b=EXKul3gzjhEObqN2Kd3vmxewzdj+Qgzw9MW09SyYR233llQAqg4b7YvM5BqzBlX1xXHy7q
	+I0NZCRJpzHHBNhPies8Z7NY6NbjwVUKPEx+JMezyECSbz0WL19X+HkafOfwm8COEtYM3s
	VLbHoYcFMWvfve+lKu5KZXpWaIRLdEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797285500;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jLeRsBYa3eb7sfzzVnt6I0N+FOnpa6ud1xb600may2U=;
	b=Bqbnx9LLNSbFCQinUmjy0bnB6hgm1nrELkgtYXcP20mXYdaaZhR3Px9wiSpeEarbfB1n+G
	NF3ibwgykDNP3RFp89W29d/+zZsjtWdXyBYw8d/cOI9NfPexdL8eN8F+YV9ugO7we3N34J
	0H4TvM3bCrmYsvKDmXVvKaQE8HBVRDY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jxbIpxPR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A7974228C;
	Mon, 14 Dec 2026 21:58:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F281F00936;
	Mon, 14 Dec 2026 21:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285499;
	bh=jLeRsBYa3eb7sfzzVnt6I0N+FOnpa6ud1xb600may2U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jxbIpxPRyrTpnZWc7Cau8erBnwHPeSaBtM1NXgdbkIa7fwn/qEDb3GQVqa6cKP8DM
	 rsWyOU/mB/ys++/9X4DJsleCMSdVo854n1XXSQweKWWmRpm0r1RUM4SW42qryTkrkn
	 Dr1yKjWgMZXB8JgezRpZaoXfGcXyXRbpvvbIeh7yPxQ270i579bBuzk6lMgCQ/PyM+
	 HbcNAGoTdx2Kk4Z25x37H5gxoyg37Rw3wyG0j3WbPHP473jwKeMiB43y3gxFM7VJGJ
	 aFmHewji2PdGpL5cnfZ0VoauIAEeANE+//BsqCvi4+bYOtZ64Bw/3W25GZr9Frs0Dh
	 7SmbaSvv/MWgw==
Message-ID: <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
Date: Mon, 14 Dec 2026 22:58:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory_hotplug: add kernel-doc summary for
 try_offline_node()
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212201536.20-1-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261212201536.20-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jqo5wqf576syyumi3rru58yiw7cuu1or
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 46FEB18000F
X-HE-Tag: 1797285500-891915
X-HE-Meta: U2FsdGVkX1/MVxIn2Kuej/2jGJh/bADxZ1uNuuukaR4b2fTszsF8UnqkDyrabmrj7Zuc0N7H8mIDsmiPFcB8d4EV+R/oWkr4N4YzAzAggUVS2ddqMeps6zZF+lFyC3ulMqi2e2fjXWr87cp0wkjmtDXR8t0SLDbUFobVNKiYW/a7BlIbePecaWUNTvKipXjM/PbInrgcRdlTMySoPdxuUheAL+2dpMdA08Gx82WaBe6lHmwoc+2WwsBlqiHoFJumChyFgxY+SaxAsrLr+AFd8HeNRBPlttnr2bjU/VdiF/sytonM/oYoDpAFDQ5LyxLmw7d8hK/JklT5OWVWor0vHF9thsZ/kKu0zw4maJrlWPuNDi1MyVcMD/SZAiKYa/1eomuQUOHlz2c+h/feoTVKsbCbzJP557S1qc0Utu80fWR6TME3kpB2dwnH93MRNgtdLPJR+f3J6YNYkKz7F1RbagORuNDPX1X4eOzJpOiM/tg7N/czxRs8txqCGIaQ6dvPK00WHAmrmjkkvVKfaEtbffP7HFBTTa242pJaJLgJzStyZWWbdtDa4U8FTd9jj1TM+A12vdyFpr5aXq5z6+UrYCgSIJFNllmYFmTDaolS5/MdqcooqatAV4yRLjjKdqwTz1oFeLkPEHv7krPozlJZHsaK6YLmy+X80303NHw2WDktJVPGBSbMsvgggWt7p5dptrwy3Uvipll372eWPIYWxESUHS7HL/lyHH6bELRLrJynZLdjtxUGmC0aYn/p6VFuX9HXO3TVcJwCS2kspt+tZsE419QTqbpAvAX/CYXtc2h0gQkDHRx+OdI6C9OFAOYwzkGkPtyVKmAanV44XmAZepBX9F7Qt/brFL3mOufo2b9TwglfAoKczwoNc/4prQ1pUCqeAP4UI8A7r/4MJHyMqUte6OHaJopbUlFNSnKRm228imWDcUK38GwSjF/rBavUz2RfIxRjoWRhweXBkil
 SHRnmfVv
 Pe9lpcpV55az50LDPj0CE2RlhVRA5wgL7pm5ALGiMtrdYgNokbXKP6c74pSs61vS4eNuA6Sit1rPoh4vAueISer8JtVOwdRaptzDsVKYXZGnu6qsJsaMQ0Ly6imsPBA6JvupT3jj7rHH8R8OEO2h8/fJGPPSdYaQJ+ggxYytCo4Z0aFOpBophWpsx4XS+GJPZSvr1ofF5+t2IsSCNExhLfS+sovNTn40C028hvdBPLOsUEQtFHt1KNY6FtLBXbZLrWBWEuK+MzfLQ/3lhYUqqoRYilyGQgWqskNOq0kbU0yPfvwFYtP75ZeY7+InkUjnba726v7+p78XDs3CY9Frw1L27jstrinxhHQK5g+LJHJ/Wrvu9AaJ9IQZPXIYLiiVY+cWurOQefu/1HgLMYSdfU6K2+fi/LCCfupAJwKhBFEtQDrLy/q1Bp4LCScAapivomLHPp30tBbHdOjO6+abDco0kjc2dIeuBHuMcrubEmEovNtJFXQPEYxbOAa6xvClKgxUGT93+2BiLSl/uPuJem5keWXZEsH++9cZr/OprO7SBNjg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 21:15, Nikolai Dokutovich wrote:
> kernel-doc -Wall reports a missing initial short description for
> try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
> the bare function name and has no "function - description" summary.
> Add one so the generated MM API documentation has a summary for the
> function.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  mm/memory_hotplug.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index b9f02bc6ed0d..37ea6f8dbb33 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
>  }
>  
>  /**
> - * try_offline_node
> + * try_offline_node - offline a memoryless node with no present CPUs


offline a node with no present memory and CPUs

?

-- 
Cheers,

David

