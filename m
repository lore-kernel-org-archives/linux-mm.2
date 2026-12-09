Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3080C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/Alvo22
Received: by kanga.kvack.org (Postfix)
	id 4C6336B05DB; Wed,  9 Dec 2026 04:33:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49D0A6B05DC; Wed,  9 Dec 2026 04:33:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38BBB6B05DD; Wed,  9 Dec 2026 04:33:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1CB426B05DB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:33:25 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A8137A0364
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:33:24 +0000 (UTC)
X-FDA: 85523931528.28.4AD0219
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id CA6071C000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:33:22 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="E/Alvo22";
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808803;
	b=GdPzQFLqfzYaWiBCJUDB0nAxU4/ATVw0n7j908E9yElBRz15MS86pe1D2g9CDK9PSR9HJZ
	f7J7Ws+PpTFxwjZPvbmvlMWwLdox65TiVkA+C3rWetE97HfT9DobqKMm67p6XxH9WltDQd
	aozl6iYTquDTunqEgYVgxOvzdc04K5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QjYEi9HbYxVul9LjJW6pVxNTJxV+TtK2+VNs4bGGFos=;
	b=MErYdMsspghyXfoEJklfhCe8E9Jy33zcuvbYDKJja/y/FIbzeYxl9XeY7cU8P8rFqJ1ASI
	YpiNhZc06o9RX8xccRKqFbF1AXnl+jjWnrI8aMR4xLxzN6CUGrPbYY6Wyzd03PVXU2p7/z
	HmIqBZ/4OFbY1Nmr4e+V/XaDLgoOsCo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="E/Alvo22";
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E13BA439E6;
	Wed,  9 Dec 2026 09:33:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3011F0092B;
	Wed,  9 Dec 2026 09:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808801;
	bh=QjYEi9HbYxVul9LjJW6pVxNTJxV+TtK2+VNs4bGGFos=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E/Alvo22W4RMXPDkuiX35DAeYMckEziinFx+rcDMo1JsoDNhNDQb7yTdeK0ik3Fab
	 78z1/2JO2zGvRxvHFnnuZK70LwsM6U2Aw/AIhqs4dR+34hS68KrguFyecC9ksNcX3e
	 qGw67LZr7ZEx2sA5FbtQ6vZZpxpf5dpqxZwamfvLS5HzjsKLOo7rEdlD4qNKy+NYTB
	 7KXVbWmtS5Qz/zq5yToYveDT8ZHKTF8WdszW5KSLAlbq1HxPb145tPxktYenABS24y
	 fOVEnCsB9Tqc6OZ7kz+wPepwUchaJz/ia+sACqsNgw0jNxN8jcoS9ULvh6NuCdyooZ
	 2tK2DyAqD8rkg==
Message-ID: <4914a35c-f629-4a33-a48d-d2b1ef206ea9@kernel.org>
Date: Wed, 9 Dec 2026 10:33:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] mm: shmem: exclude swapin-error markers from swap
 usage
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <dc3a6675dbb91a98c29dcc8a851f8de9a81edb6c.1796799525.git.baolin.wang@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <dc3a6675dbb91a98c29dcc8a851f8de9a81edb6c.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CA6071C000F
X-Rspam-User:
X-Stat-Signature: 3yq5xy5mcfqh31wtxiqdimxqfkn7s49h
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808802-699193
X-HE-Meta: U2FsdGVkX18hC+/Yl8MyxZ9UW7koaZzW7JsJ6jjuaX+rqh+iraiw1E9o7EGAmUaPw63nEQlKKQPuqc4Jh7YtSau7NXLmT1rleRh3I4CwB5ba0X0FQJmpmyWpkUxhsfuxmBdGIK3dG18FByyI17yNvUJIw7UWSEbth1abWQteMxtB8iegVjOhxTTmKsDIw8gq1nxADLq/6OcaKdyXkM9hltpsOp3n8YtKqdCysQzxugIlXPNFyzHxV4nw+mT65MkjVnzSYzkyqtVNP1U0zlUOUj2QFgAbCHugNrBLZKiMDe9kKYAt2FrDuukgiCIdXDIlRM7CG05QoIToQdJOt5S64u8Zg0WPZrtyptZ6Pv1WgoyphMP71jLp2TJtOaZEwcmnfwi+FRykt4kPVykGK4J6qimuN7asARTtCP350pZx4Naf+YQr3KfraVwghqAuDv6v9ZeuHEstIZsiKOZXuiZeMMo8VuJHTIt6GDDCqE/ontp/N6tqBGphsuKs+9AIgyxzUhnr0xKhqP0Xv73kDVX0BICvC3gExYfPPdfTMSewyQLveFuJRUymUodxM0kHlRT+hTPP+VHLe3BFo9Nn3RWWJCvk4YHPICkl+LWgF/+lwEkmWBpYuA773WOcHrNrsHIyocY9Shnndd2J+11bQhBtwwHFX2lVRPwz9L5fnTO4/XdwNHHocAMsU/CLjc79JSsHTF1prTsnomarVGoADKsGmLJAeuBBG2tbPr82hWlZuyadcjSju4Ye0M07PCcYh5qsfZgNHMwY9EHeqsg4M34IziLrH2XY20hLZD4btfdRgza5b85hdnWbitHQPsUYN+s3ANWcNQCaYlRMZ37xScvHnOTIoA2v6/n8u69nojLJXmKQbtfZe9g6Cv82DEtN3OtsfUN+4ZuvkqfcNqtZGdtmrQCbmARVtZyrRLq+1i2+wY7m/vZB7JQMtjkESISjzJC6vXoqgWssbDiaVhQIYxu
 QAovqsnK
 8IpidzRcKnWYhOuTnBfXUNblE877Yw9enfoQtFf0ykuS7TZ2iD3pKNZFz602HBnYtnZbrpyAoztYCFxoc/yq2PETykV+c7klTP5P13+KsGC0gXp6DAqLXEyOFluoGeg5upD26xsvOED8RhkRJyC7QxfRprWOYj0x5qdjsvJG7plOzGFvS9ypsA6SlokQ/AfiMwOfnYCfRTNsiSvCu0qv0ms+NG3eGNt8X51ryFKod834pm9si50gnSEPFwyPqLM1jCBW+NF+us+8ss5lirORP67gIERKJ3m15N+n68VL3oyYkoNzzTk6kbN6Rp3fbkAx1nAdYtarDbL3mYlGaeIL+ZM9awOEZalcGjkqYlbCT/nleqGLPVebL34WeeplEb6EJ3Ra9J7BpZN/dBVWxIkXi9XZ+hgTMGxR+LKpK1KyDU7Igh2zhNqNN9/JDu0TaqLz7rrCcCGK4Sr13SlhlqYXCm70V3eLupnd6butyhEfAb56Eg4eY5n/9Twy9QZRl6BsZ62gbKuD+Z02bpZDa2Jx/ylpamEjQL1wGl/jVBv5VwS/nRmIc35vCg1T6aUfdpxv3ska1dT+j0nsgaBzQiP0EAcWPiFoEYsYGGi2vTHUgelGJiNY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 08:10, Baolin Wang wrote:
> shmem_partial_swap_usage() counts all XArray value entries as swapped
> pages. This includes swapin-error markers, whose swap slots have already
> been freed, inflating the swap usage reported by smaps and smaps_rollup.
> 
> Count only values representing real swap entries with softleaf_is_swap().
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312f3b
> Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem error at swapoff time")
> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

