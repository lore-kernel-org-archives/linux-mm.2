Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B6AE606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRqUMH1f
Received: by kanga.kvack.org (Postfix)
	id 2E4396B05E6; Fri, 11 Dec 2026 07:23:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BBD76B06F3; Fri, 11 Dec 2026 07:23:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D1E36B06F4; Fri, 11 Dec 2026 07:23:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E75C66B06F3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:23:05 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 72FAE120799
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:05 +0000 (UTC)
X-FDA: 85531616730.27.2FFCACE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id BFF4FA000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:03 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iRqUMH1f;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796991783;
	b=6MaWLMZMELcMmm9frdIrHInmEbU+bkuz2BerZFizbtsfMnzfImKC5HVumCt5If/dS+2v/s
	YOKc6WVtr+4BiPN4LkS+1COKfxZ/1gPfp/UN6PPzpZ0Frh4cC1ceYXblqMXePNy31hD5Ap
	p8Zf9wKbahDAN5y2t8NNkiAMuXDAG/4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796991783;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RdtLddx49Eqki7v5to9dVDudOrOx/TJUluWthLoYFcU=;
	b=7IHO+PtpHIuz5qEr056ypVruPEUZ4f9auNl1IVb5+IwGWtCdAlnrWuFVqVs4w0udaFz4tQ
	boOvRO0PppTXh04qAlQ6+s64Aj8g3IDGV9MbKw2/XbDcTS4tKTZ53K5MXTkUhxi0iH6AVx
	1/278nonoPlVqzj0oXVgty7PNydCV4M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iRqUMH1f;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58356620D2;
	Fri, 11 Dec 2026 12:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133F91F0093B;
	Fri, 11 Dec 2026 12:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991782;
	bh=RdtLddx49Eqki7v5to9dVDudOrOx/TJUluWthLoYFcU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iRqUMH1f+ufagg3pM8r/gyGrPNSyeQ1JlMZVBfJQlMxLwvRrLvEMnvSVa0pc7Dyzl
	 +XLKEfGEtvt1sNHw+x3diKt/yA6pw8+5joqh4tn2VKSmZEdzzn6EfX8X4axR0HiHIc
	 JMy6ErhU48GlzT1uHwSiESqonmvxBxFusIFL2Inuhaqil6i+65arbx0XsoNOXSi+B9
	 BWx4o5Ums/xkqQxmSuI1Wt1F8PVbXa8/XhZb0QR7+Scs+3VysKqYSbxyBqi4p7rH1D
	 q7N0PS9RKrsmjxzf4FKa0GiEmojyEvYQwgX/aPVVNcQDV46c9b4NuMB1S/UnyT7uXS
	 sqKdVR/dg4BzQ==
Message-ID: <sashiko-outbox-263374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] kho: allow disabling KHO at runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-2-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
 <20261210-kho-runtime-disable-v4-2-1cd6fb99a347@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:23:00 +0000
X-Stat-Signature: smqh7whk64paujy9fdccxzskp77ood7b
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BFF4FA000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796991783-779258
X-HE-Meta: U2FsdGVkX1+pWB51HAmPEEWXtn+eg/GxzZrIqmwr+naQ85Iu22GGnKMxx1fgmHvYXFYI6wFIYFVFlKfZDJrmt1P6bhI4jbno4dvWxwx7k/D8vXL3Jer3O9MBdnEDNKLwXptnx933DUlB5ugSTq36FS8cjTklAEPslpA6yZ6z5/fHLYc8xVdqzQl+gFG+IPD5h5aSPmAyw/VjeGHhmXVKzAXhhcBqLbZ/A9aPn1+osL4bdA+rutFIc8EmWfQJSSM/WEgD1qVMlqtIMbrjg6NpZOEEHzZgz3DMf/b14dNKS8gSynLdauKctBz2z/HxBLKVjuNky4RV8cZ0du2r6yei/DETlZcrrV3V8CLfuNBovzo7F02bts5F1F4xPmEF5djwunli33+TyYmgPn9ZfJwBiv/0TFP5yO4dqPXkKRx3XLTPWvJvRXI74YDa5QkfDnYOJXff3kbeliJoh78AZPzIQDmmKM+toRXsNDtHOlTxy3WLKLKYjsTblntltTX4wiFbwARztLTB0Il+iGtBl/3n7HR8z49Pow/j0m7oNqwKufqZYHWgyDeyrQ+GNup+LqG0CoGRxAwJdtCcNb/pau5dvhMTfL4G/YVejcJqW6BLW2DBOGndkiHURHbvOci1hjfor7y77f7wrd5ICK1mhV/xS5cxpA0pME/7SznJbPX/Ehgf2kHlBK+CWtrDUATXbBdzcbZ45nxLKHCV1/P9aGaDT9sU2T9ypSX2jsJ+rvDJ3FPZZ0s5SmSm8LsudjThxWEY6VHvFluX8NOgURB+Gfj08XNKNtmP3UVsY1nSW2QLwFEkgosfA3WLkxMZ1IgJnEXuV6PR2Ha2rfODvS9OlRg5ns5YFvNItc6H0gSBqgIp6cO6PmOEDelTvky5wa/KwR1yBkWgEr8i2jfrSQxV2XAi9cNekW0sULBXEkNxKug2Gsk2kkS9JYtqc8tTOLtqvlF0Wj7nT6sgn1My96V1Nkd
 CDnXRIn5
 YCxWRR/q1GgKzXyBJqUPXWnoTB0s3+IDE5w0VtfZ5T74d/xVAdZUyHHAgxVVL3G0q7llA3yGugeX/oJykANXAkhsu9vLQgzvlQuB9MhdcvN1yKwqe335GDGAq/d6/p2G/z48bdFHkshULglQFFwNTa7k0dSrLZZWffSaAE8rgMyCa8IGh7J0iDjUg6Pcfpqk+54xcPjxzY0xQOdpdnboGE80wSGgFxs9bx7ugHp6LhKqLJKNisn57ZwovOqgpr0vczTjitRwaJjs4BtOh2IogoSEzetjQhL9LnF2aYwy5W2NHBRGWifobAXvHQ1A1eQUVItdTrHysCEFO6+4yIl/6DNHJJH+Wug7L4Nii3+PTC57wVexm5ci/RtX2JvNr+4CjJnsBh4uki+bd2pnbToJNyia/I61T7aLWBkP+3Z3vtk4R+U1jwCOjFzRC6/nrZ9FsaahuUYRCGjTeP05FAuNL8pSFsOzqq7dJmgXvckHU47XU03P4rbSB/foPf3U9PB4Edq8UMW0Oj5qBpP/WqYvkaAAN8/ApXC39KLghTvT4BPmn5f03w0lsp0gN67G0+elx/35lWta8OoI/XOABnfdRBVwTRarw0gj69uImGYx6UO+BCHGFtxrmviuvQvyWFHiw08dMh1+3rgUi8X8Pw3iA49oojV58fKgPEeWSRFFhTG+41PNWeXALq148iBAqAZTUaxiD0xk0XigpUZajRKLhos2ijfkQnkxRlhf+wiadjIgO5zUWQyW1y7dx23Qaej60cWCng/3gRd7W6NvbUCEN8XWFlCh9/eDuGFIFZTYTXPhCKUuojuOBzoon3kx40tYu+jHr/VhqMvMVFybnopZq+gcgyDNMha4AfUxhk09aIkIi6ReXOhYPLDJbcpeZmxK2Vlhi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] kho: incoming bootmem trapped as CMA and handles leaked when
  KHO disabled
- [Medium] kho: unaddressed core-mm maintainer objection to
  cma_pageblocks helpers
- [Medium] kho: unaddressed maintainer objection to runtime-disable ABI
  and mm hooks
- [Low] kho: cma_pageblocks handles leaked when kho_alloc_bootmem_cpb()
  fails
- [Low] kho: kho_bootmem_cpb pointer array leaked by kho_disable()
- [Low] kho: kho_disable() mixes guard(mutex) cleanup with goto
  unwinding
- [Low] kho: unmarked totalcma_pages and zone->cma_pages reads race with
  kho_disable()
--

commit 2cb024933c0bd30ee6c5210bd7cb4400b2e8d265
Author: Avi Kivity <avi@scylladb.com>

kho: allow disabling KHO at runtime

This commit adds /sys/kernel/kho/enabled to disable KHO at runtime and
release its MIGRATE_CMA bootmem areas back to general use via the
cma_pageblocks helpers.

> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/A=
BI/testing/sysfs-kernel-kho
> new file mode 100644
> index 0000000000000..3342b6e2ee126
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,12 @@
> +What:		/sys/kernel/kho/enabled
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	linux-mm@kvack.org
> +Description:
> +		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
> +
> +		Writing 0 disables KHO and returns its bootmem areas, which
> +		are otherwise restricted to movable allocations, to general
> +		use. This fails with -EBUSY while a kexec image is loaded or
> +		live update is enabled. Once disabled, KHO cannot be enabled
> +		again until the next boot; writing 1 then fails with -EINVAL.

[Severity: Medium]
As reported by Mike Rapoport on v3 [1], this still introduces the
/sys/kernel/kho/enabled runtime-disable ABI and relies on KHO-only core-mm
cma_pageblocks helpers, despite the KHO maintainer's objection in favor of
using the existing kho=3Doff boot parameter.  Has that objection been
resolved?

[ ... ]

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 15fb892a4412d..b6346359799d3 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c

[ ... ]

> @@ -1860,38 +1864,32 @@ static int __init kho_kexec_metadata_init(const v=
oid *fdt)

[ ... ]

> +static void __init kho_claim_incoming_bootmem(void)
>  {
> +	kho_alloc_bootmem_cpb();
> =20
> +	for (int i =3D 0; i < kho_bootmem_cnt; i++) {
> +		/*
> +		 * A KHO boot can reserve CMA areas inside bootmem; those are
> +		 * left to mm/cma.c.
> +		 */
> +		struct cma_pageblocks *cpb =3D
> +			cma_pageblocks_claim(PHYS_PFN(kho_bootmem[i].addr),
> +					     PHYS_PFN(kho_bootmem[i].size));

[Severity: Medium]
As reported by David Hildenbrand (Arm) on v3 [2], this still depends on
core-mm changes added solely for KHO runtime disablement -- the
cma_pageblocks helpers in commit "mm/page_alloc: add cma_pageblocks
handles" and the concurrent zone->cma_pages handling in
mm/memory_hotplug.c.  Has core-mm maintainer agreement been reached on
adding these hooks?

> +		if (kho_bootmem_cpb)
> +			kho_bootmem_cpb[i] =3D cpb;
>  	}
>  }

[Severity: Low]
Does this leak the struct cma_pageblocks handle returned by
cma_pageblocks_claim() when kho_alloc_bootmem_cpb() fails?  The same
happens for cma_pageblocks_init_reserved() in the cold-boot loop of
kho_init().  Adding an else kfree(cpb) branch would avoid leaking those
allocations.

> @@ -1902,7 +1900,7 @@ static __init int kho_init(void)
>  	int err =3D 0;
> =20
>  	if (is_kho_boot())
> -		kho_account_incoming_bootmem();
> +		kho_claim_incoming_bootmem();
> =20
>  	if (!kho_enable)
>  		return 0;

[Severity: Medium]
On a KHO boot with kho=3Doff, kho_init() calls kho_claim_incoming_bootmem()
and then returns early because kho_enable is false.  Does this leave all
incoming bootmem areas permanently trapped as MIGRATE_CMA and counted in
zone->cma_pages and totalcma_pages, while leaking kho_bootmem_cpb and the
claimed cma_pageblocks handles?

Because kho_enable is already false, writing 0 to /sys/kernel/kho/enabled
returns immediately from kho_disable() without releasing those areas or
clearing kho_bootmem_cnt.  The same leak happens if kho_init() jumps to
err_free_bootmem on a KHO boot.

[ ... ]

> @@ -2205,3 +2202,138 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned long released =3D 0;
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Held across the release of the bootmem areas, so that a concurrent
> +	 * disable or a read of the enabled attribute only completes once the
> +	 * bootmem areas are fully released.
> +	 */
> +	guard(mutex)(&kho_disable_lock);
> +
> +	if (!kho_enable)
> +		return 0;
> +
> +	/*
> +	 * Holding the kexec lock serializes against kexec_file_load(), which
> +	 * places segments into bootmem and skips checksum verification based
> +	 * on kho_is_enabled().
> +	 */
> +	if (!kexec_trylock())
> +		return -EBUSY;
> +
> +	/*
> +	 * A loaded image may have segments in bootmem and no checksums, and
> +	 * live update relies on KHO to carry its state over.
> +	 */
> +	if (kexec_image || liveupdate_enabled()) {
> +		err =3D -EBUSY;
> +		goto out_unlock;
> +	}

[ ... ]

> +	for (i =3D 0; kho_bootmem_cpb && i < cnt; i++) {
> +		released +=3D cma_pageblocks_release(kho_bootmem_cpb[i]);

[Severity: Low]
Can concurrent reads of /proc/meminfo, /proc/zoneinfo, or __show_mem()
trigger KCSAN data races here?  cma_pageblocks_release() now updates
zone->cma_pages and totalcma_pages at runtime with WRITE_ONCE(), while
zone_cma_pages() (called locklessly from zoneinfo_show_print()),
meminfo_proc_show(), and __show_mem() still perform plain unmarked loads
of those counters.

> +		kho_bootmem_cpb[i] =3D NULL;
> +	}

[Severity: Low]
Does kho_disable() leak the kho_bootmem_cpb array itself?  Each element is
released and cleared, but kho_bootmem_cpb is never passed to kfree() and
set to NULL even though KHO cannot be re-enabled afterwards.

> +
> +	pr_info("disabled, released %lu pages from %u bootmem areas\n",
> +		released, cnt);
> +	return 0;
> +
> +out_unlock:
> +	kexec_unlock();
> +	return err;
> +}

[Severity: Low]
This isn't a bug, but kho_disable() mixes guard(mutex)(&kho_disable_lock)
with goto-based error unwinding.  Since out_unlock has only one caller,
calling kexec_unlock() and returning -EBUSY inline avoids the goto and
drops the err variable.

[1] https://lore.kernel.org/r/axqYlGgYaYvfDaqc@kernel.org
[2] https://lore.kernel.org/r/157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v4-0-1cd6fb99a347@scylladb.com?part=3D2

