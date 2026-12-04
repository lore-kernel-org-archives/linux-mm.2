Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDD05606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 20:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ce3Ofcf2
Received: by kanga.kvack.org (Postfix)
	id A865E6B00EF; Fri,  4 Dec 2026 15:42:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A10BC6B05B1; Fri,  4 Dec 2026 15:42:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D7D76B05B4; Fri,  4 Dec 2026 15:42:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5CD1D6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:42:26 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D78E81605A7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:42:25 +0000 (UTC)
X-FDA: 85507473450.06.E5AE467
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf31.hostedemail.com (Postfix) with ESMTP id E5B3E20002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:42:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ce3Ofcf2;
	spf=pass (imf31.hostedemail.com: domain of vdonnefort@google.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=vdonnefort@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796416944;
	b=4d37EbEJRvlu/qeOqkDYgp9oeGD2O5XOALj14qtZC2/SzyAnKu6nebTDZTdET8CO4/CrIU
	BsYBT9+J2BMgazPRWY+qU5zQbwffb400//PWWhopHLUoS3xDehNxu74pV8Vzse7KABAucR
	mM/tUmSiFiuy08zweIEmXcaXL1nd2B4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796416944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
	b=MQ32HjuWy39svnvJH60INph0KipkRQvNOFKK1CRkHC7gwTxzSkgRoDRScxFBmVrHEOY8Pr
	f4V7r/RwWEmisw9v/UdcR97qmVD/IRRogL7N5YCthX5tssZj4F/1ZfsvulLURQeVmtOrIT
	C/ZB6zMttmUNGi70iEOcL5PnBowQwmY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ce3Ofcf2;
	spf=pass (imf31.hostedemail.com: domain of vdonnefort@google.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=vdonnefort@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so10075255e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 12:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796416942; x=1797021742; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=Ce3Ofcf2J4JscKzffsIjD4YnKkdQ9qGky3VNltMGvZCvyxKPd5g/dWm1qdtAPhNpcU
         upCQmxNMI8F/ZFX5i4Ro81ImLzp8k8FZ1JuPPy3zyfwf7c4B9pHEszsKM7b5np+slzGK
         f/D2T7+E9Vi1zkIV0rMoe18AZrVWsgpbBG6d+ov/mv680JnJJ/Q4gDyuA5O6pZeJNU8S
         DUt9c98gx1GZWPLWs/YMeTinoMICInDpMe6X5LCsPAmFokbqWo5g6DKTVn3BOnEovgdJ
         hXnTemILzsFD9A17cZN5tdkbCjOhOwr+bRzy8D+NMCCVQIEG1bujVmO0QjYGxxTDLk4W
         HEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416942; x=1797021742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=AoAS7LtXmDuk2MOXKEnZADV5z0fcWXJah8fMZ/edmSK4oRlTFVqXKrINZlYGSlXdWU
         QJKzG711qDpFoM36O9z2yPQPTLi84rF3o3Gxhf7TAnXEvmH2EJC1XpNJI5ali0wF5FnU
         Cj4oHclmA5RRa4fYgmkwMnkLnh/oV0qGoNgVoMtn9gYEb6TPA6ikfrl9kDsE30C4pcVv
         v4MqUU79uMk1HIq1steLCMiB9KOKlTj9FtrktyFpP3PyR+QqG6NAcsnwgMhFsR1+08KD
         OiPAs4AEtamvcK1B89WHoFaE+thcJF372A8t8vKYXPL8ybvP5Eex3JicfXQtWYpp5yvP
         F5Ew==
X-Forwarded-Encrypted: i=1; AL+hErGNR0vCGdKv/WvwRI5whIiyNjcMPaAhcyQSWlNM/54LkVF7Mjuh0yHrjoXM/Pg7xAXooFj5chFcSw==@kvack.org
X-Gm-Message-State: APuU4Z9P2x97znmgfPALIRmWgxqn88hoy37V6DXPAn9ybxX75KWxG5mM
	mVpgNCNTX8ymAb0QnxIqd9RT0jGBTLgFJ0bAfNsDSbs/5kh8IJEWiju3Poar6qdp7w==
X-Gm-Gg: AZFdTZeyCXmkj6h7EfnJ1URyHkz/DpWb7frOVtX6yvMj53jiWxwAITxSjsQM1ITNEPk
	TN8T6noVGkL0fB5y26sFKCRxuG03vVzjR077BjOayiwkbGWdD84KMuVgrFFIKCq2uyKpq1BvmzE
	6CPas3llqxsPMNeayYw3nWhnQfh9oD26ktoGEajceaj/ZJ8QNZKXANSUefcuM+C/APkR4wynUXF
	DgH97p9wbeDE1+hMyXAJtK4FDdF0kQAjA5pg6VS4ED0rw7QeMwpI4unTCzQ7gLTA+5s5/Imcmzd
	jqCfNFxTFNK1XIWQPUaSMRBZGVjuL8O/GEZO08wzHbTdNge/GeVLXBI1ibR26hwa1tyoUxbkCPT
	Hf727s5KOJ2XnVC0UFCFu/X9VpeMsp1bXrQLj2tTY0YgKDrR3iDTbuQXk2yL6/fxqME5K1SaO2r
	488oygwJxDjDSWQssote0OZUOzRPGK2CM8T5GMgcbVvoam0W0oTovKmy2dtJFq57KNq4ZDowz4d
	TTNkFRdYOFXQmNmL2PsEQpzmX90CQlrmlYsJi6EblQ9VKkJGgQAkO6z2UZ1Gf9HEBjRXSviiOeM
	6M880QBC7UP9Bu97MdfXUbw0IxJum/ZQnLE8A4rQsGmD15NZL17dczlz7a5EZiaFszxnyYd57qj
	ys4JUTONV8EoAyyhb7eIo6pxMnjN6PdBmqr0GlxUnZg==
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr40644145e9.19.1796416941734;
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm7545224f8f.10.2026.12.04.12.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Date: Fri, 4 Dec 2026 20:42:17 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>, mark.rutland@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sumit.garg@kernel.org,
	sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org,
	david@kernel.org, danielmentz@google.com,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <axMlqcGkay7HC2vf@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E5B3E20002
X-Rspam-User:
X-Stat-Signature: 494wgom7k7hz3k7e6t6d3ahoox4u3wik
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796416943-273541
X-HE-Meta: U2FsdGVkX1/NRpF0NfhZ0QQK6x+u/ZafIy1naklXmbP1yproP1D/wv05oduhPcs7o/HCiDkbZtiiz97BxO98QEhfD+r9bw4/UctO7WG5mKsXSujLnUtOLNrrfsQeNT34DaDudRpRyi6z1Vr9eLJawxM0Py2WL5hV1AkRr+8kp+zBmcAvCKPqRyvdRwf6NPCz15WRvY6o1QJEhFljcaSpFhlNIKUdc3F3Iu+PoBV6dK6abC9F6BUAtpWDKHJt8xkPOE0gFRGIG53tyFRLZreE9LlP1FBv0K1jgxA/eMs9VbEd2MQVf85OVweXzqwymrbIH5qxxgQufxd3xUICQlW0GJJm1YXf235CSo5ckgSJvfno8GflnI4/LTJon/yPlyk8JcTItmzg6YpsMuQwr232e+sdWe2KS/G6tXBl3eQhAf9mcjtdvKFxYIvP1EfkonpolST8Zl163h4Pep/PZKSd1c4OzIQ8I6ZDcG5gMKNcVKBtSgRZnfIIBs0sVN145lZO+CpgyahbqqPqNt9xX+us8NE7M8IKMgiMnaDMvwtRn2K7AyFBOJt11V2dmIfBFQYreRyjzqpm8UMXZ/K8k7kZ2+i2MFpvAq6bP6EN8wMtpLd0xLhblPyrohEq0pD++WmbkDOPt6w8Fn3VVw+QXmE2dTQQ4GmmRdlkDEtivLGS5w2DnWT4APN4B0RA7aSmHYeS7RAF56e8m6i9/11BzkRmBriFCOI6c2lgkNR6qkAXk4mMNaKIWTuFbgDO+/hIwmJukMruPaPWa9vDzAyA7bqes2nKp2a2tf+Lh5NqahwOMLYc4xiZdk2h3RlJ7GidoqhwutdGqKor0fXsDUQpvoRIWa2zR4l8FrsuyNlJZ/Cx6JBPEagweTMnIduGBuqwM8LIkReD9FNxRNdSQazWSRg2PWLvwzgOiqbWOjj2P4CrI24vqZniL0Ql8Db9N6JyxGSDiCE6tX1ycRDP5/GW8Ni
 uu+zb7Vp
 jS4svNVryYUfZHni8j3GAkfKYVXjvLj5zPL3S1RnSBKn4bKq3XFXaC+boqmmMyV6yfT3V1TPMFW7vWXU6gkZZqPwFLeAfTOkuO4YFGCp07K8+tmVZDU42MaU0al2BW3IbGUTXfX76rUf0+O+CpW3//fsuQc7KpoCg5qzhtLBtioJVfidENHpxSOl8YFHIqUDpG3s/9GN7a1mYysMwwRypR0ZpK6LegnDP6Yiz5jSi33a+HY91sW3v6ucChC7hcRAQb4P/wsZrleyALbIsjC20BzN/m27U1nRjzvJfAYl2haUUsyabPDX19cGIxuKnMLw+V3t1CL8cJQo7OeeNTby8sS/jxLrYLO9CO485cLIif+8ukwSVdnya6xdDeGa2bezaIXKuxxNudQj3wpUplY6UXeJQ+oTb8gQ8Q3q2dUubNntOTUKgrbLJBzLA8ufOomTmOgDw7hAp6jy0isI+AJo62RDmTrTU7ogScBgG01E7csIR6nmoXCUVpDoaZu413PEauw3fduBW8M27sdXnCvEL3z72iXwx6HFkeCPU6Kyv73zVd/Rucn+7L3d1oqru6JsiG8k9edAqkIRf4qtWCpYjdMtey92QWTtvCAPzX6dw1URbjWWPZxOt+9LlbzcrejRpAEFKCXCTGC9a/VTalABXOwqydhitSqtvUCJGHdWL1WNvG0X7GXtcJVxQoa1/KwtnAGpc5zEwjBqmHCJaN3lChADaMKkIFzom+lBbzzU0Lp51AQgj7PBpUYdOqJrraB7u0hLSc62u+rjOM2/k7H+5A0T2QWoBSvyeKVviOJ3Gk2yNMt7Xo6RXCy9UQg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:47:52PM +0000, Robin Murphy wrote:
> On 11/11/2026 11:07 am, Vincent Donnefort wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> > 
> > Ideally, lent memory would be "no-map" but that would mean giving up
> > MiBs of useful memory, so let's try to do better with the help of a CMA
> > pool.
> > 
> > On arm64, modifying the direct map at runtime is generally restricted
> > because the linear map defaults to block mapping and splitting blocks at
> > runtime may trigger fatal page fault, unless the CPU implements BBML3
> > or the entire direct map was mapped at page granularity from boot.
> > Forcing last-level mappings system-wide incurs a severe penalty we want
> > to avoid. Instead, this series introduces targeted last-level mappings
> > for designated memory regions, along with a generic "lendable-dma-pool"
> > CMA driver to manage unmapping and remapping on lend/reclaim transitions:
> 
> This has a lot of conceptual overlap with the ongoing CoCo work here:
> 
> https://lore.kernel.org/r/20261202095446.2029567-1-aneesh.kumar@kernel.org
> 
> Delegating memory to a Secure TEE should be the exact same thing as
> delegating memory to a CCA guest in terms of kernel housekeeping - a page
> goes into a different PAS and we can (and must) no longer touch it, that's
> that. Shared memory is actually in the same boat too, it's just "delegated"
> from a guest back to the host, and while the guest does still touch the
> memory in this case, it's still a change of PAS (from Realm back to NS) with
> a potentially similar degree of linear map manipulation.

The way the isolation is enforced changes what the kernel has to do. On a CCA
host, delegation is internal to KVM and doesn't unmap the linear map at all. So
there's no abstraction to reuse.

That series from Aneesh is strictly guest side, and is about sharing memory
(contrary to lending the memory). And just like CCA on the host, it does leave
the memory mapped into the linear map. I do not see any abstraction that
could be reused either.

However, the MEMBLOCK_PTEMAP introduced in this series could benefit CCA guests
by having a fixed-size pool known to contain last-level mappings while keeping
the rest of the linear map with block mappings.

> 
> I appreciate that there are still differences, like some TEEs only being
> prepared to share specific fixed ranges of memory, that justify some new DT
> bindings and/or other specific discovery mechanisms, but beyond that can we
> please try to converge on a single common abstraction of memory state,
> rather than have multiple different implementations of the same thing? Not
> to mention the potential for conflicts - what happens if a CCA guest wants
> to interact directly with a TEE and tries to delegate a Realm IPA through
> this standalone dma-pool mechanism?

the lendable-dma-pool doesn't delegate, it only lets the caller zap and restore
the stage-1 direct map. The caller transport driver owns the actual delegation
protocal.

The guest would need to unmap that memory from its linear map.

Do CCA guests support FF-A anyway? If it does, it would simply have to call the
dma_zap_direct_map() before lending the memory (doesn't even need a pool, since
can_set_direct_map() is already true for those guests).

-- 
Vincent

> 
> To me this still looks suspiciously like all the previous vendor-specific
> "secure heap" proposals in a trenchcoat...
> 
> Thanks,
> Robin.
> 
> > 
> > 1. memblock:
> >     - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.
> > 
> > 2. dma-mapping:
> >     - Introduce the "lendable-dma-pool" CMA reserved-memory driver, along with
> >       generic dma_zap_direct_map() and dma_restore_direct_map() APIs to unmap
> >       pages from the direct map and restore them.
> > 
> > 3. arm64 direct map support:
> >     - Implement the "lendable-dma-pool" hooks.
> > 
> > 4. OP-TEE support:
> >     - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
> >       dma_zap_direct_map() and dma_restore_direct_map().
> > 
> > Testing:
> > ========
> > 
> > Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
> > under both SMC and FF-A transports [2]
> > 
> > static void dump_direct_map(const char *label)
> > {
> > 	printf("\n=== %s ===\n", label);
> > 	fflush(stdout);
> > 	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
> > 	fflush(stdout);
> > }
> > 
> > int main(int argc, char *argv[])
> > {
> > 	int heap_fd;
> > 	int dmabuf_fd;
> > 	struct dma_heap_allocation_data data = { 0 };
> > 	size_t size = 1024 * 1024; /* 1MB */
> > 
> > 	if (argc > 1)
> > 		size = strtoul(argv[1], NULL, 0);
> > 
> > 	dump_direct_map("BEFORE ALLOCATION");
> > 
> > 	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
> > 	if (heap_fd < 0) {
> > 		perror("open /dev/dma_heap/protected,secure-video");
> > 		return 1;
> > 	}
> > 
> > 	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
> > 	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);
> > 
> > 	data.len = size;
> > 	data.fd_flags = O_RDWR | O_CLOEXEC;
> > 	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
> > 		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
> > 		close(heap_fd);
> > 		return 1;
> > 	}
> > 
> > 	dmabuf_fd = data.fd;
> > 	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);
> > 
> > 	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");
> > 
> > 	printf("\nReleasing dmabuf_fd...\n");
> > 	close(dmabuf_fd);
> > 	close(heap_fd);
> > 
> > 	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");
> > 
> > 	return 0;
> > }
> > 
> > [1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
> > [2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8
> > 
> > Changelog:
> > 
> > v3:
> >    - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
> >      "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
> >    - move conflict check to flag-setting time in memblock_setclr_flag()
> >      (Mike)
> >    - Rebase onto v7.4-rc1.
> > 
> > v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
> >    - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
> >    - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
> >    - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
> >    - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
> >    - dt-bindings: Document arm,ffa-lend-pool (Rob)
> >    - Rework the Optee support with a separate ffa_lend_pool.c file.
> >    - use walk_kernel_page_table_range_lockless() for
> >      can_set_direct_map_range() to fix folded page table (Sashiko)
> >    - Add missing TLB flush in ffa_prepare_lend()
> >    - Disable hibernation
> >    - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)
> > 
> > v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)
> > 
> > Vincent Donnefort (8):
> >    memblock: Introduce MEMBLOCK_PTEMAP
> >    arm64: Add support for MEMBLOCK_PTEMAP
> >    dma-contiguous: Expose rmem_cma_ops
> >    dt-bindings: reserved-memory: Add lendable-dma-pool
> >    dma-mapping: Introduce lendable-dma-pool
> >    arm64: Introduce direct_map_is_ptemap()
> >    arm64: Add support for lendable-dma-pool
> >    optee: Add support for lendable-dma-pool
> > 
> >   .../reserved-memory/lendable-dma-pool.yaml    |  58 +++++
> >   arch/arm64/Kconfig                            |   1 +
> >   arch/arm64/include/asm/set_memory.h           |   6 +
> >   arch/arm64/mm/dma-mapping.c                   |  71 +++++
> >   arch/arm64/mm/mmu.c                           |  22 +-
> >   arch/arm64/mm/pageattr.c                      | 121 ++++++++-
> >   drivers/tee/optee/protmem.c                   |  48 +++-
> >   include/linux/dma-map-ops.h                   |   9 +
> >   include/linux/dma-mapping.h                   |  16 ++
> >   include/linux/memblock.h                      |   9 +
> >   kernel/dma/Kconfig                            |   3 +
> >   kernel/dma/Makefile                           |   1 +
> >   kernel/dma/contiguous.c                       |   4 +-
> >   kernel/dma/contiguous.h                       |  10 +
> >   kernel/dma/lendable.c                         | 243 ++++++++++++++++++
> >   mm/memblock.c                                 |  39 ++-
> >   16 files changed, 630 insertions(+), 31 deletions(-)
> >   create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
> >   create mode 100644 kernel/dma/contiguous.h
> >   create mode 100644 kernel/dma/lendable.c
> > 
> > 
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 

