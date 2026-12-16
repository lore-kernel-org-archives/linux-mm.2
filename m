Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F275A606A332
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8zPd0Hd
Received: by kanga.kvack.org (Postfix)
	id 156566B05CE; Wed, 16 Dec 2026 05:05:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12DD56B05CF; Wed, 16 Dec 2026 05:05:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 044056B05D0; Wed, 16 Dec 2026 05:05:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C76F56B05CE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:05:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6C2F980972
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:18 +0000 (UTC)
X-FDA: 85549413516.26.17305AC
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8EA1740012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p8zPd0Hd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415516;
	b=zw+qJI4wiact46THRsQ6g2UJF84dNAYHF/J89pwD8Iv8raXt4F1p/IljCWpjPyAdkDzlM9
	Wl+OxAxz1FdQ/gRtn++MBsX4SeyWWfqkgRXNKiwTjeTNkUffGuWLA7XYZv+qW1WEcRLV/s
	mIOOPgX4/+WbPMm7NMRiBm25HKLU2VQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KKQ0yLQzw+Vb4i+yYLE/n+AqB5+gk7e5AytsI0HbKuA=;
	b=zmbkQ26MsCIeaukSno/84hDtrEiSdrnQ1jW4+3lJFtb8gx303N3JGp9So5U6GLOa53eaSL
	RWP+cR60N5ni6wTWtVOxCncIoxpNKc7qDIqV02GmrxXOKA+MzyzBsdQhpog/w34uaeYjfd
	TRRUzt2S10LV2W/fRuoE860WGqDGGrw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p8zPd0Hd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f47a86637fso10421575ad.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415515; x=1798020315; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KKQ0yLQzw+Vb4i+yYLE/n+AqB5+gk7e5AytsI0HbKuA=;
        b=p8zPd0HdRA4PNUtusS+1ye2QMSKKWg6z+E5G0i15Ma11HzgNJqI5Lf27kqqtN+AnEa
         c+qeHb08+v1rorYn4WOlIjXD1jAGcp+RO9Y17OOfjntqQbVUyeyCOwDNkqHsV3ArWfNS
         /bEBThNcWK9yJxu3PcbiV+ihEAZWDUffcEsZ0LBvM9Fq5oO91ieAV9cOZcx9msrcd6tv
         1LhsItjhDer1MGbL8y5N1Gs8pNQPYF7BVuwabEeDSfG9O6Pd8eGVr6BN80i4eTrOOCnp
         wytCo/tU1SeOoVINc/hVUW0mCkqj4qvT6s0w/IXccb5+L58TMoClC+okPMrgcMIfQLZU
         Pw6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415515; x=1798020315;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQ0yLQzw+Vb4i+yYLE/n+AqB5+gk7e5AytsI0HbKuA=;
        b=pldf2eJe/Ajm4bpN+PQErwn8RRK72BFjyJYUHLLjR3DuMtNPqzyik2Pyal5nrJ3ZUW
         KsxXtggDxwFeWKcmaQ8MTsV62J2r0selBU+cqHWLqyhD8Y/orKeVe25mnsxD37+DS496
         JOIYlw/eeRLshiSB8Dqr3FXqiW2t8xPt1NSIDniE2fQsa/N/vLeMxbtm9USh0dvvycxA
         eq6FrD+DCkUxAU9tdtqECNZfR2iPwoHbf+sa0O83lJ15loB2j/KUD20p7y+9is8wJfRP
         ePRCElpaViLdUhkpgOa7U6yJqCHB19p1gvQW7+eIalpk37RWsDpJW8Q9WFh3DuA+5oiZ
         +g8g==
X-Forwarded-Encrypted: i=1; AL+hErFC2IKh3R125PjsLaYFbRsrIu41LFZ7g6Xb7G53iinCWRmSqqfp70XcVH4QcxjPgx66pdcJXM+PEw==@kvack.org
X-Gm-Message-State: AB4q+uHPY5i0X4pRADfeh/dW6wWXLs/KyC1Yr94u+ZJS2k9YurCH+Ji9
	eRgTXOskfcCyc0uqIzomqf2F3A6jy4beDncItjz6LlX5/97l2ljek0XB
X-Gm-Gg: AZFdTZdbq5E955acnh167MxFE49wTIGM4APbAhgigqR8Ji0mSh1gXSBHPpRgfXLKM/5
	a2x1SZMizXf8iKips/gakrW2wvBqTcfJdNUVM0FjB6mZma4dho51yJJLmV80b5l/LPXoYplSu3z
	88L8bI1fcStzA4zuUvloDIniUdChUdHA/fDQ43Fd7xuKbS3e77uypP9CFk0Bdn7h3LTI4uvPscr
	DnNUYIwTzLo5dRgN2dZ4PI9E7qpj3/xdlqD5kfdiB5idqtc0xxMVpp+fbnKdGfpRkKf25f9Ww67
	mnlxtSj+wNs7JVcZwICwG2txUgvWVL4G7DN+Akk6FWYojWmt5v48v+gSJMYr6CZ9MDkS9JQ4VlC
	xWxNEBos8cq2EodSMWsWZuFIgvSbkRmR/zW1j2Cm1WuPSlE3t0jxC2zxtGnsTaVDi+zuxoestDN
	h9fhgLSN0Z4h7LXCNwU6D+7jOdayuDvhkGGk77OBKm0DHXjKsNzQspMgNAvbrswfcHnnPBGR6kH
	Auuzs/FNqM3xXkUBLWaqM4ONO1iTuiLskv3duV6uEQSXrCP2JNOOBMQnysvh82iQLjrvIrEnm4/
	BLKSyIKwMeUMAszKCM00h2sEDYpi9o1Hd03/lIiFv43s8vyLBHVy+T8vtfvf/x82xskEFVZAIYp
	NDz0tdR5wA1CxUhecxiQ=
X-Received: by 2002:a17:903:1b6b:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f51f416b5dmr18409635ad.20.1797415515236;
        Wed, 16 Dec 2026 02:05:15 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm43768745ad.53.2026.12.16.02.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:05:14 -0800 (PST)
Date: Wed, 16 Dec 2026 18:05:09 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <ayJggLuYCea3ONGi@KASONG-MC4>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8EA1740012
X-Stat-Signature: jne6tg1s4sni3a33pizafk6sx83bwbow
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415516-553759
X-HE-Meta: U2FsdGVkX1+9fZQnpRH0oWkj2KhGBGxwqypuafe9XeyJZTLcfbMnlcJgAfrrJvesvmlj6kbq0N7BJ0pJGDIMuOveDxe804B4pWW8xxKy7agD+aONBTviRoVCllHJTRI6PlmZGfLzeMfgjeos4EYMV+DNu1b21HYQh/4Vg+I5u9C7vn5bkHQKXE12DNo8YLLXnH6z7Brau0m7GkIiQpae4xx2LGmCJ1HLl0vTYY+brF6W/vifKso2pw8YYJbWjhWImWmmqbEvgv/qySpsKBGcl77iBr4/AwWp5PkYCcWoxGkuF9/MNpilnYQGxM5aUq2sohB09sOEzQJeJhk6j7uuXxmB7MG6ctCeozix+a3jlHLQz6B5MHwPDTwB8fki1RSu4tsiJnJJgE3GIrCFEqnf06bJFZbKbGitxKvSiwjIGF1J8s3/esn1V7FoK102xKrHfvgWuYREMXja1/ORHNpD8ocWSKV+FaNkJGcWsj/p4Yab7lkksX3ClaVLX/oCooIG9juqFVzhGlZwoBpqHB8QF7tkfg7WHOsWNL+RROXnbaBykJjOm8dsu7VG25SwecgNznKo9A6WtwK4skz2ugdVGSE/H7DO64nftAT5/ptuHKYyna/w6fjPQviYEk6q3inQmx5lbLl4tyIMVoQLB6NfknbHec+IpeH5adnED6H589fU7pjr0a4BTxoX+xckvDqodqCa+kGYCjhCRvAldpQFew8Wqn7aSQyD2AkVlq/OH8lkuGKoxQVTjXVoTwni03i2Ts9KNUIwS2MJ8aeaIDJuA6wFrmNpdHqeVQlv/TLjJ0xTY6FNoQC+4r1ksMdOuG04RzsFyvDjfKVo2kueCUNEvXCWqpyBe0RdNNUy2E/90afCC4X7vDWhBv1ACE2th45gXPgnqZgpGm4HmiEPrK9y+kqO+M5xRetjpTmC1En7UA7cTeKd7GDbkQCFWaNTd/Wih9aVNrKRLQJ8DkfBipI
 ySgN1dGZ
 WQA3cx2kkxyw4rZw4eKjyhixFdnXBdacFeYwcJ5pFJj89bVcGS3G2cbsesxUpCHNcDrFZsl/FY7LyGpCHOiW3HdHDLDUBWbPx1aNDu3UKzi9iFft56kYxC0rrS2XVUvYcHI2fbk/aBZ6om71jsvQ1RT8ZGge9Q93cMjnNCJGVUVBFS0k923R+Sg+eqObaD7/qgG5yS305Se8gDUAn8Ry1nmWFRMqU+dwgyGdZUwTKAtSe5OwlItO9vBoAEqWwvlCK27uaKuHwGUdY4qoUekQo4RIM043CgXxU6h47l5W+xrTpOsYuuxQQb2IttcWKQ1PVZa7A+NFjU3IgebGpaNrtnQBE65PC1HDPAwi9lReogpbsK1g3sj2CA7SSjpadHaniOSV+ZFwFvIAC7qnI7xx/9MV8pO7Dfsffj4UpzbgfqLS/BL8Jdnp8O9DRb/p2yKK8lbz3V7+aTyGa5QEwGQVyqkSjkkr5gM1c7CwlJtx7o3Q0fMdm/FpJR4GPFqz6LB3bjmjwbetygQJirTOBXJQy/DH1npxV2Jxl8RTXQxgbJG8gInzmA7MOQHoLblSgKSexh4oeqCWx9HExNQQEJDNH0clndZo379VHptNTas0zQIdqgzzRquAOXOB82XIjWMOLS7jT21GWU0PfeEucVI2teYTH3k9E4pXfki8fUK+9FzQS2cwz5xOAXDxtF1drBWw0OMCmef9mDPDxAZDpDzx+B3h4PxumlK3FB8BzsrwN6KY7tstrWMHpctFhCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:17:28AM +0800, Joshua Hahn wrote:
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> apart from waking kswapd, the retry can't do better than the atomic
> attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
> 
> In theory, another task (e.g. kswapd) can free pages in the meantime,
> which would let the second attempt succeed. But in a VM with
> vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> succeeded.
> 
> Skip the retry under PF_MEMALLOC and put the cluster back on the free
> list, as the existing failure path does. Callers outside of reclaim are
> left unchanged and keep the fallback.
> 
> Previously, the futile second attempt was made without __GFP_NOWARN,
> and at Meta this led to O(100k) warnings per day across the fleet.
> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/swapfile.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
 
Hi Joshua,

Thanks for the patch!

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..759bb5746aa11 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
>  
>  /*
>   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> - * then fallback to sleeping allocation.
> + * then fallback to sleeping allocation outside of reclaim.
>   */
>  static struct swap_cluster_info *
>  swap_cluster_populate(struct swap_info_struct *si,
> @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
>  					      __GFP_NOWARN, true))
>  		return ci;
>  
> +	/*
> +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> +	 * watermark as the atomic attempt, so it is unlikely to do better.
> +	 */

I was reworking on a mempool for the allocation here to make it
more stable and hopefully get rid of the sleep allocation completely.
Too many things piled up, so it's not ready yet :P, we used to have
more NOWARN at related places.

> +	if (current->flags & PF_MEMALLOC) {
> +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> +		spin_unlock(&ci->lock);
> +		return NULL;
> +	}
> +

This looks good to me but as other comments pointed out, maybe the
first allocation can be made with GFP_ATOMIC while you are at it,
especially for the defrag mode, right?

