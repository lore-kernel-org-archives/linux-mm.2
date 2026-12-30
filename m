Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFC85606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUvOvAxA
Received: by kanga.kvack.org (Postfix)
	id B9CDB6B05B9; Wed, 30 Dec 2026 15:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B731C6B05C0; Wed, 30 Dec 2026 15:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7AE66B05C2; Wed, 30 Dec 2026 15:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7FF296B05B9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:00:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6955B120629
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:00:22 +0000 (UTC)
X-FDA: 85601716284.20.E523A97
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5F0A38000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:00:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUvOvAxA;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660820;
	b=EL+R1ai1RIRo+RNE0SZLranDf9zQJ7iA5VqpnXn7esru7c28hNrKGBQCeg+mRUzd9Sz3eH
	hZ7/dr3AXj9DjA9q51o4JxUE5LhYuObuL0AG01s6te+FBeTpGCIXzUZWcnJV2eb/QpafPS
	NfvYYmg4QUtvUStcG60w+eWWbPs8t+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660820;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iqWLzSh9pCebfNim+X7dIIqtrftdVlifkZk1vYbzf38=;
	b=ktOGW+uSNTHbf0L9O+OzxdIpcWCtwBgBAYoeM1AFuzgiFucewuIikOCKhtL0knwNzsjOsH
	MgASIcHWAJ5/zPUzZZ1YlxpJ6piNk5cn0YIHnfjSmH25avHrgkIXdBenKRoC1VSWfMUPMU
	676Unn1yAXqLCgH7T8u+/qulVnxZkFI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUvOvAxA;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC4104452A;
	Wed, 30 Dec 2026 20:00:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5157B1F000DB;
	Wed, 30 Dec 2026 20:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660819;
	bh=iqWLzSh9pCebfNim+X7dIIqtrftdVlifkZk1vYbzf38=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cUvOvAxAdh148bmKDKI150Y8tSPUZWOuf4GdqopObHf6ax47+d3GPhFmFkqClpDZL
	 NMC9c4rjccuNI3ZWLj1Fe9LPHZwvm2/4ixEfO8CkwxclFgEZcjB0LIKkh68q4ylX0G
	 FrvAERnmlaESSgYtu25njmo9+YR707K7d8/rcyCd/JukpgkfOWpCUz0PIaQqtc7U78
	 L/bXpPl/iQBmBLNg6GqUkf2qYqlLPQqWQR37toLaoxP39OkFgdTPFfhIMA0f1Pk4o6
	 fSbhJL63MVFe13It3wckGc0Uk0MYjUz8H8TGaHY0ffd/UAswYiMIEcM7Q9DKDyS1bW
	 5e1gaPGpQeuHQ==
Message-ID: <d2e74404-f30d-4d09-a4b8-09696b72ed2e@kernel.org>
Date: Wed, 30 Dec 2026 21:00:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/mremap: keep soft-dirty when moving whole page
 tables
To: i@dz.ax, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5F0A38000C
X-Rspam-User:
X-Stat-Signature: 4gjeog815swt5zncazte583ywrp3jjzu
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660820-33004
X-HE-Meta: U2FsdGVkX183ngKWCfBsnFM1ho6GWYw9E/zD16D0haqs3+JPUdNpsNrbckbh3gxM/kfYSJnEyED9Tvue1zFc4HyLkzxQaCN4t+3tCayLELn0WpAT+VTrvKM7AnsioTH1xGHiKoBckhZp89lm5qHPjQNFBM2eXV8HhE1Xv1peStSAtaAezJAGEs0iQp8anhQQSiLNooqmbmq4EwncxuGw0+EJPmzI8URRX5zvz4J72UEOjtRPHdlcBuujoqG6y+xgZP3R8F1pkEuYupU6lc7b4XSLjWk4DC8Zw9PT+XHuPZ/YdMErvygNY0Zr94U7Hk1H2v16VQYeaXDyRpDBmh0YfjoBb2Gim4FQmNBUN0i8pnkwA9ZSxPN/ev7ibQT7X1CLp+SxyCZz1UMuK4MayNJkXHWWLvOFa80sy4EKwEaqK1rbfkh1ojHmG4bhH3hoECSqmsKAUAtgbIi5yLfxngPlQmPntPhE+/EvrgSPmJd6Uib8zVyc3J5GkWRd+tTFohDDJyVnH6vjjl31PIWUGgL8dRO6jJiqEycj2mRONLP3xB91KNVcMP+sIAjA5uiSVOynbM6YRi2OZ0Hw+p9PjvrqXzN8skZq2Uroj2vlK++guoI2xZ2DjwVZn5IBjMWz0pqVa0Q3TFwBX07JiO4c4EL4XCO2gRk2IB8D0/ogWEVwblyyNBom/3QTYzkPlQ2T4H2f6Uhqr1ZMgyhoFhBLOHFsEqfcAv9ehegSm5vE9shHqGqx9lzujXTdtNfQ53JrqeDP/XMv5CwiBhqnT3iVrew9lET0F1QyRkwLoTfVcl5b68iAj31afR32nw5lw5JE+uAgMBbGo8ZCXYeqN2VCXzEzsANbA1xpu0tQKKE96Zqm8V9akqhJdCAMXHtmynFRWuD8oM1IrGWyIvMrhDAJuUfxj2Hyfsg0eoeb6P1aBkXT2Z8uKzd2swvz3mlzSR8WUjvGu2n6DUmsw1MOM8nmXK4
 HFCGaz0F
 7Vsyy4bHxjly2rskywTZwT7KoClrTRydi6EJHCFA9L4TfGqRiipIoVgiKj40krZq8DE1f+CjakLVT3lVOKye/rGArQ7aHFLKUBo8qIgbcVtfg6ntJGV1/CGxjR9jjSXxSWbICW+APmyEBlta2gCnyePGzMmV1c1mv4+MoEneLooygfy86aitzaY033eSUDa3k8XR8Q563F9A4ogIh4tLgfCmXI+bFfGm786HqveGHYrGAqaLsnrw4bIjWOpgZbgCNF7U8CdfZPVajQwC5D6BSN/eX6hkNj9f8H8YyAk/Ojl4y8mdjhs0E18zWFa5A3CoahPQDvJtWnFfiy8LqNoTcsmvLmqP1YcA+OCikgXopyQyHwAYDJN9arVVf2f4lyt/Vaee0+p6VXjTSzJcr64UeY5Q9QfJbML/LDysScJVgPC1XvCx2O0jEgKOeWPrBaOh4PVYnMDDkgGUwzlErzK4OoGNllkrZqbAE9hY06aUSBx9f3aog51RnM5kRPffyr370CRHJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 06:41, David Zhuang via B4 Relay wrote:
> An incremental CRIU dump can restore stale data after a process moves
> memory with mremap(). If source and destination are both PMD- or
> PUD-aligned, mremap() relinks whole page tables and, unlike when it moves
> individual entries, does not mark the moved pages as soft-dirty. The
> destination then reads as clean although its contents changed.
> 
> Patch 1 marks the destination VMA soft-dirty when a page table was moved.
> The page table is still moved as a whole. Patch 2 adds a selftest.
> 
> A small reproducer populates the source, clears soft-dirty, calls mremap()
> and counts the moved pages that pagemap does not report as soft-dirty:
> 
>                                               pages   missed   missed
>                                                       before   after
>   8 MiB, PMD-aligned                           2048     2048        0
>   8 MiB, PMD-aligned, MREMAP_DONTUNMAP         2048     2048        0
>   8 MiB, not PMD-aligned (control)             2048        0        0
>   3 MiB, PMD-aligned                            768      512        0
>   1 GiB, PUD-aligned, one page per 2 MiB        512      512        0
> 
> The trade-off: VM_SOFTDIRTY covers a whole VMA. If the destination was
> merged with an adjacent VMA, the clean pages of that neighbour are reported
> as soft-dirty too, until soft-dirty is cleared the next time. The next
> incremental dump can therefore be larger than necessary, but it is not
> missing any data. Marking the moved entries one by one would be precise,
> but it would bring back the walk that moving the page table avoids. Moves
> that do not relink a page table are not affected.
> 
> UFFDIO_MOVE had similar gaps, which were recently fixed in commit
> 0d6153c3e4af ("userfaultfd: mark zero pages moved by UFFDIO_MOVE
> soft-dirty") and commit c1bbd603c642 ("userfaultfd: mark THPs moved by
> UFFDIO_MOVE soft-dirty"), with mremap() as the reference behaviour.
> 
> Testing, on x86-64 in a KVM guest, on the base commit with and without
> patch 1, with PROVE_LOCKING, DEBUG_VM and PAGE_TABLE_CHECK enabled:
> 
>  - soft-dirty: the two new PMD-aligned cases fail without patch 1 and pass
>    with it, in 3 out of 3 runs each. All other cases pass on both kernels.
>  - mremap_test: no failures on either kernel.
>  - With allocation failures injected into mremap() after it had moved a
>    page table, the move was reverted and the adjacent, merged VMA stayed
>    clean.
>  - No lockdep, DEBUG_VM or page table check reports.
>  - mm/mremap.c also builds with CONFIG_MEM_SOFT_DIRTY=n.
> 
> Not tested: other architectures, and soft-dirty after moving file-backed or
> shared mappings. Performance was not measured.
> 
> Use of tools: AI coding assistants (Pi among them) were used to
> find the problem, to write the reproducer, both patches, the changelogs and
> this cover letter, and to build and test the kernels as described above.
> 
> Note for stable trees: trees without commit 6707915e030a ("mm: propagate
> VM_SOFTDIRTY on merge") need that commit as well, because a later VMA merge
> can otherwise drop the flag again.
> 

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

