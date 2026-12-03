Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B12EC606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCJ8KVZ3
Received: by kanga.kvack.org (Postfix)
	id D35726B05B6; Thu,  3 Dec 2026 09:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0D0C6B05C0; Thu,  3 Dec 2026 09:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4A1C6B05C3; Thu,  3 Dec 2026 09:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D7306B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:59:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 03A52A8349
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:59:46 +0000 (UTC)
X-FDA: 85502981214.17.6B6BA21
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0F1A21C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:59:44 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rCJ8KVZ3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.176 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309985;
	b=GVeiSr3NoJmekHfdJJuhNHjiCAfjWGqqyYwbxwnIyvpFWZ/ihiw1RgkMaszXWeA1j5cN/w
	6opgccDYUphomLcAmA9ahJyw7LQvUuRNjBeKHvRosNljuSEtuW0G12bM0wybLREb4M0IXb
	8uUt+VKatKQFsqQ5C3QNOQIt4a5wVYE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309985;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O+BSQ46pDNZReNaoNtHL3l7WF6sV5jSBXmuZ4cRdsMk=;
	b=DMtLqcI3lDRLJEd/FgP/5X7n4eJO8bCjYw+VaVDRwXJJUHvfECEQHgdIBfmV6CBNtruKUM
	yntVGVCW+RYi5x8jOrqBOzN0Pg1dmYmzy8oMN2C4VgDmsJHc1945rBqAjBzoIfympsSWEx
	VQyj5++R7qDGbwwntKSvZu5rp21RpmI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rCJ8KVZ3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.176 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=UsvN0CWndLfXub6WiKrw6fj6Mx8EguCcg6kc0msuWMU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309983; v=1; x=1796914783;
 b=rCJ8KVZ3MUbpxQkJ8iUtS+8tObY10KE+wHj5Cs9hhvrX/Uzd5IudezjE9WItb4eNV4DOuZh+
 ZePX0ept2DD+rbWGB5n3qZuUrOQOQePnNNm3+usBNX/UWEKyna8pDchCbT6qyOZjyzOEIYwVsGV
 gjM+pM8DOZ6emvxHgGy2rbPA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f03cd6c6397f5486;
	Thu, 03 Dec 2026 14:59:43 +0000
X-Mizu-Trace-ID: f03cd6c6397f5486
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:59:00 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Niklas Schnelle <schnelle@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-s390@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH slab/for-next v2 09/14] iommu: specify SLAB_MAY_ACCOUNT
 for slab-backed page table caches
Message-ID: <axGDcx3Bo45HapJW@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-9-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-9-7c680f02a734@kernel.org>
X-Stat-Signature: 3ze6sypqc1wukk6bfeg7cicm8bs13kjt
X-Rspamd-Queue-Id: 0F1A21C0009
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796309984-900194
X-HE-Meta: U2FsdGVkX19DB7d4hMqILSAaCtYc/7efusSSpxKG4rl+p41P/gSxDQKJTEZhEs+qHG5Y3ataOtv+B9X/b5iel+6Oy7/Zti/tfVChMujTv6HJL+GvOavhaCB2pyP/Ed++mAzsOJ0rhyE1iHKPtui26nynR4p3zvVnBi0YyB2qEE5enLWQ2ZEx0MToEkoN3Wv18/31lyd59S1L7Eda9cC13soNtScvPYeQt0RBVU1gtfWEVFCDQvv7sBCUg5BOIYVO0rHFvb9+TQ8D54WLHVuWMjX80R0ZWJm0fuefrVL1DvrrJNi1Wc6dm48xqVawSyonmfGTMaNzR7lYZX3PPWeeVwWoqrYVLWAnH/+WCXKAWzmrj8k+fMIy8ImCZWqsWxAuweG1vunEnq9+8xuu8OB/DUDTQnNdSHLaFIbBgBbRKa/Nz9x99+uemX/gmhrkfziKHxupuhuUOBc9r+a/0+GIAq5+VQjSDHSVj4m0C4H6tOR6H5Pxeh8sttpA2IdQGwkujSn+8Z+rM9mSXtaEPdH8WwJDCL2C/SvmBLbVuLjSaQAIPDfpf8wwmmKRTpCxTVA8AmqL9mpvpx5at6QSELCUL2XCwDA+FuV4y0NJ7DYqgA/Mve/5rTTxFPqlJSntsjil1D2SqRXR1E6Ho8ZRCpKtPuN0n3i3LI7YHSrwlgk9yR1mmiTUahM0zJzMEbw6ZMTGnDhnhhDgnqVeMPolYEe5w+SKds/1CSh0+qv7SPxbUPbSFKCNIjM+868jGBVXWDzDFfVs3hix7+dWCStyFpZYABF9CjjLhdrFoz9pVkWFmB9cU1YGAm6wduG2VG32brt3mXSKnATOPOjeoIUTA4m7qo/6vMaJ/P6URhdabfDyXRFwswaSNccwVpN2wz00xyE1qplEhtJ2ctyUxZT/i1FXJzqF6Y6t2vd8EjkMND8qSWPZfAr8z0XVzSgdY/xbY/4ljNw3rJ/GW40PyfTErCt
 xRy9rG9M
 MTnpwvkLf9Q0FGbnrLiAADmgSM5QYgI5VGiqSloOcjl9fIMYClXnEDJa8guQT7pLIFz6Cx8wdyJHppP0hPJHIkY7mGlq5tq+r9+8RUvJen0xE/FOosySIVpyHgN+Hw9s29FiYmmyxL2iWgH1/mU/T42GC4YePHkWC2v4wykdsv5Fl5s4L+unT4dj+3mM/oOM/2Eyle4UT8LJ30/OzPgGBD0ZBmeRKGhRbannB6GCd/uGLvf9OjgvA968CHqJPM7nxA9+7JK37y0wAQILOolLylsWUzPmMpaGkv/St9kmg4+gDCHzsUyP1A7vzl/GUUB/kz5x3QR/hA8Wv/E5wVJEdYpePCk1tSasSmTO1i5JXJdyodQ8TGLrxLiMyvN3AKQxpzOlVHEr3YmwkDFbKTCLCiTs4gUlNJI1O8e6HDwkfUhkHtC6y0NZxQTBKEnzwmetAItfRpOgbmLlmiZ4ZabUiMaiQbJDrPY68YDEy+vwCYn85+eVE9Qb3bS4N7d6C33jeoj4Z8fHayuue6fE0McxPPx1/3TPbGGFHNXD23l7FaLbaMQPbx4yb5dkZZUrvg9sMXs1zESHL+eAY9+2ggT1kXbLnrzB2/2tOg7BQ+pbTYmH+306cGbRU+pVEFuELxZWGAVF/3qUooWBcRBgBMoHBmRjPpVJ6x4/UmZHfr/4RDwoSs4R5fqYKwPo3ax5BhkRipSWxISjCr5a7D7knJEZHqHUBwmtJtZ0zt8fXnRRgaXKbJ/jABnyL04dEHb9glTIP7HwT49tevgkOusX9JfKxra9mDSZuiQB7e13dWO4isj8oUjSih5QCgrjnlruBpIQlZBDwDgvI6+rPXUXX3NkLGQWoNtkobv17Xv2kzMXNOhnp/080wNbRiHT42/XJT5UpAppRcYjM7XEJH7KFXjAkP/J1Tw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:10PM +0000, Harry Yoo (Meta) wrote:
> vfio, iommufd and vhost-vdpa call iommu_map() with GFP_KERNEL_ACCOUNT
> and the gfp is passed down to the drivers' page table allocations.
> Specify SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Paths:
>   VFIO_IOMMU_MAP_DMA -> iommu_map(GFP_KERNEL_ACCOUNT)
>     -> s390_iommu_map_pages() -> dma_walk_cpu_trans()
>     -> kmem_cache_alloc(dma_{region,page}_table_cache)
>   iommu_map(GFP_KERNEL_ACCOUNT) -> arm_v7s_map_pages()
>     -> __arm_v7s_alloc_table() -> kmem_cache_zalloc(data->l2_tables)
>   iommu_map(GFP_KERNEL_ACCOUNT) -> sun50i_iommu_map()
>     -> sun50i_dte_get_page_table() -> kmem_cache_zalloc(iommu->pt_pool)
> 
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>
> Cc: Niklas Schnelle <schnelle@linux.ibm.com>
> Cc: Matthew Rosato <mjrosato@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Chen-Yu Tsai <wens@kernel.org>
> Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
> Cc: Samuel Holland <samuel@sholland.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: iommu@lists.linux.dev
> Cc: linux-s390@vger.kernel.org
> Cc: linux-sunxi@lists.linux.dev
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  drivers/iommu/io-pgtable-arm-v7s.c | 2 +-
>  drivers/iommu/s390-iommu.c         | 4 ++--
>  drivers/iommu/sun50i-iommu.c       | 3 ++-
>  3 files changed, 5 insertions(+), 4 deletions(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

