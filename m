Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F113A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcMzh7Ah
Received: by kanga.kvack.org (Postfix)
	id 0FE376B05FE; Wed,  2 Dec 2026 04:13:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B0316B0606; Wed,  2 Dec 2026 04:13:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE0F76B0609; Wed,  2 Dec 2026 04:13:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C5D6B6B05FE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:13:48 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 54B0E40227
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:48 +0000 (UTC)
X-FDA: 85498480536.03.7B0F0FA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8709120006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:46 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FcMzh7Ah;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202826;
	b=NLgwN2HobxzSj7FHQXCoxAGejvoguKgkD5UDM6CRkg5nO4VkB39894sYhmF3g2VbsrXceC
	S6pZFdTSd4PiAA2EF7Zi1MdbIMf11GvmUOUaUk3Vo6hgjrmpfIPdSGDFn/qQ5Vb1o8zaDo
	ywMTk8dW815ugzWAEaphKMB3MLsPtCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kdn5xss2UA6m1wLnFaocWNb6Qs5JKMoi/innsMebbWg=;
	b=wXCjayY5G4L1Ka1bpjgfBLneH2qrVgRMiy7CjoBzMEFcPXWYoENO96PtOtBItqlMYKBAj8
	N6UEF0CNXI2Vy10/SA9zkaOYeINh1E13qcOvwON+3bdF6FMu4Pixgz/XAN8I8nSQJNhGbR
	gl73ifL6a5sUvLBjtHgUQtIcflTcvD4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FcMzh7Ah;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72B6544118;
	Wed,  2 Dec 2026 09:13:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BA91F00896;
	Wed,  2 Dec 2026 09:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202825;
	bh=Kdn5xss2UA6m1wLnFaocWNb6Qs5JKMoi/innsMebbWg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FcMzh7AhX4fGZhZLOpaJefN+kzRg9H1taCKtK42n5ntjMxZAwiWg6Im18hlf0xACk
	 5jXquNrVl02wYxH7/JeJZoaPkFcZYYjziKpzXbwbyXknxrj4TLezT3O7cn/iB0Wo2C
	 cQE3BwQdrNv5AbL9kPDTwa/lJnh+2eg40zwiFbDBssRGUq62rmGr0iP+OYZ66jtfib
	 mxV1BOQNpTO1oA1jH6Sjplyo6IHUmhUrPE3+ZGMkSk1zzCso5L57gi49Z4iYU1vanh
	 6wFbmUJ90vlgvuPzlJnqnA73nATztlat/RwymA4HhFMACjsVMY0cRrU4kl2wdMg0rE
	 LctiUxiygRUNg==
Message-ID: <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
Date: Wed, 2 Dec 2026 10:13:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Wen Jiang <jiangwenxiaomi@gmail.com>, akpm@linux-foundation.org,
 catalin.marinas@arm.com, will@kernel.org, urezki@gmail.com,
 linux-mm@kvack.org
Cc: baohua@kernel.org, dev.jain@arm.com, ryan.roberts@arm.com,
 anshuman.khandual@arm.com, rppt@kernel.org, leo.yan@arm.com,
 xueyuan.chen21@gmail.com, chleroy@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com,
 jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261107134953.748622-10-jiangwenxiaomi@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 8709120006
X-Rspam-User:
X-Stat-Signature: bc7hujxw5zuyizja6kpz916naxm1tap4
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796202826-524247
X-HE-Meta: U2FsdGVkX1/c664MUBZlLI64GR2K94pge+ZCZTjBwMJx/WM5NoPb7kJKBsdQx9Evzc0W85G++TgbQpb67ZJBO0BkpoMV4kvEjBKWUnJfX8Cmo/NfdT2Y5xMKxnNU1NFaWmmM/WwqcrnmTbcDMAe1Fq5KaketAvIqplOeOArmfAG8Q98eA1QPPl5tA8prDcdzhYX6DJAWlxFnaL65YNTMrCZ/UFL5sYMUYvyrjo2dWYQ7RlK3ViDSs1Kydmt2aPdIHRdnaAQwYYpqKnsZfFujn7FR4fxJ2qClms3dYoceXdWQ90HtNn9IhQQXVNPO9JNc0fdou8bGoIMC5zUw6qEmNbipPRXaed0QPXKAhqCp1da8XFywPd2/5b21TSQXvJ4+JXVgZXccREWU9O2+hmlPRBM45AqKTqPPt9oXgyKgPSmspO2yH5pLFA/F87gDqb/9emWpwuRVMGm9+ipHddkUXD0dgpAFhaUAXlIPXM2kEskXOTeWV0+qR342BtXHaPcAnx+p3ae4sVWv+jfdUpY26GhmWdt75Vfpsrh4Jw7urUav4VODBrAvM+26l61BF6zG775+j5Hzn1525uiEPfPyBuCaYLW3Z+KHUCfqtoqaByFOZkqVhdNw5nKtlFFCRyZ30vSaqo3NggXe/12HVtm/oY17LW/5o4Oizm7QUUKmjdxtNXr2CRVwJqeVW1S8hwRovzr253M8630yflPJ03JHpMeOeCHxko6OluqgFqJ9trKTlvzhOQYIIQqgSOq8EgUstzq0xS3InNsz2B4OhqrCZtg79OrQLeG7eGdgOGgkJx+3dkYc1sSs+GHN9rvfZJ7W7sJQlBWhjRPa1YHQHBTSzgcYvgMMQdGwUs4aV1l6hQ+De90cT+9GN0EKNs170QmfljomRlx0T8sRYjNYp5nvvmuevFjjL9ZjPh39XGNBFqjenQ9642cUohGO9RbE60yNnGLhEsTP4X5jfLCv2yo
 8KoWPT+z
 S+QQdPE9Fcd8MBIfcW3zNvzwChO03chuTjcpAlHqDPic/sSc4Pb1tR2CVrEOO7mBhlYPiBhplTVO1tdVXEJB747sdY6LpBvi8TtBBg0zacf4gJvG+o3LXWx1snmegIGyhkw+alTl3RTLf+nBkcPFmRFUC1oNiyJSIo6PlOsiUOL+cYbf6sTEBSTEgKvr+sMLEYkJlKfC2yV/xNSpBIQpu4HaCVzpZx204vSbbPGNkDIgWg2n9Jhh7NsBOwquUxHmslMaACFsMzM1M3UAYUEnDzZlEgF2z6D6tMv6dKuxk2wbWriRH90X6ge0LpEg3evhc/18lrwJvmyqMzsvAM7mjG+7/5/iz4KKzdaXfp/eUBYpWuCXRhwdPV8fT1/wz9gbGgxF4sb5zQXvQfegs3lXTeFZ94PUXtGKlkr2QkXVsu8rxlsVJB+z4DMI2jvicUsmZ2G3LqfHwyqXhcx9DS+tq+3ygm+2Iq15v9RzlP9WdcvMi4/iQMjLY5oPOqnVKwtfaSWMRYyrdiDCcSiObu1ooaFW1fhuCnF6OYUt2/ciUY8NvfffLlAoUZrzVDl4vZLIlw+pAgEjq4K3IFW+x5Z9X+RvV1hohNelbDEmXdkXaqJgyS+cpRHrltGfrHBuggLT/ZtboBhJgOcHQdo5t0eQ6qdwWF6d9o70JnPa7F4F5JZho1iTyj7HX0dyRLW2eBSwv1LVS6iYVLV9XVxdmw9SGIu19GA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/7/26 14:49, Wen Jiang wrote:
> From: "Barry Song (Xiaomi)" <baohua@kernel.org>
> 
> In many cases, the pages passed to vmap() may include high-order
> pages. For example, the systemheap often allocates pages in descending
> order: order 8, then 4, then 0. Currently, vmap() iterates over every
> page individually—even pages inside a high-order block are handled
> one by one.
> 
> This patch detects physically contiguous pages (regardless of whether
> they are compound or non-compound) by scanning with
> num_pages_contiguous(), and maps them as a single contiguous block
> whenever possible. The mapping order is determined by taking the
> minimum of the contiguous page count and the pfn alignment, allowing
> graceful degradation when pfn alignment is less than the contiguous
> range.
> 
> Pages with the same page_shift are coalesced and mapped via
> vmap_pages_range_noflush_walk() to avoid page table rewalk.
> 
> As users typically allocate memory in descending orders (e.g.
> 8 → 4 → 0), once an order-0 page is encountered, we stop scanning
> for contiguous pages since subsequent pages are likely order-0 as well.
> 
> With large mappings, vmap_try_huge_pmd() may free an empty PTE table
> left behind by an earlier vunmap() and install a PMD while vread_iter()
> walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
> area until the mapping is complete, as __vmalloc_node_range_noprof()
> already does, so that vread_iter() skips it.
> 
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> Co-developed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
> Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> Tested-by: Leo Yan <leo.yan@arm.com>
> Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> ---

Apparently this thing here fixes an issue:

When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
cause a NULL pointer dereference in show_numa_info():
CPU 0                               CPU 1 (/proc/vmallocinfo)
-----                               -------------------------
vmap(..., VM_MAP_PUT_PAGES, ...)
  area = get_vm_area_caller(...)
    alloc_vmap_area()
      // publishes va->vm into
      // vn->busy.head without
      // VM_UNINITIALIZED
  vmap_pages_range_batched(...)
  area->pages = pages;
  area->nr_pages = count;
                                    show_busy_info()
                                      spin_lock(&vn->busy.lock);
                                      // v->flags lacks VM_UNINITIALIZED
                                      smp_rmb();
                                      show_numa_info(m, v, counters)
                                        for (i = 0; i < v->nr_pages; ...)
                                          v->pages[i] // NULL dereference
In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
without setting VM_UNINITIALIZED in area->flags and links it into
vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
subsequently assigns area->pages and area->nr_pages without holding
vn->busy.lock, without using VM_UNINITIALIZED and
clear_vm_uninitialized_flag(), and without a write memory barrier ordering
the two stores. When show_busy_info() concurrently traverses vn->busy.head
under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invokes
show_numa_info(). Because the stores to area->pages and area->nr_pages are
unserialized and unordered, compiler or CPU reordering allows
show_numa_info() to observe a non-zero v->nr_pages while v->pages is still
NULL, crashing the kernel when dereferencing v->pages[i].

-- 
Cheers,

David

