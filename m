Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66DD4606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVG4Xz9d
Received: by kanga.kvack.org (Postfix)
	id 7AA986B05B3; Sun, 29 Nov 2026 16:13:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75A2D6B05B4; Sun, 29 Nov 2026 16:13:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 648D86B05B5; Sun, 29 Nov 2026 16:13:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3AF906B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:13:40 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 15734408DC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:13:39 +0000 (UTC)
X-FDA: 85489408158.02.09DCB93
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 51BA740006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:13:37 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kVG4Xz9d;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795986817;
	b=eBocC4qpKpG7ZKZx8CpmJt0bqbkX5zC/zbR3Ts6DQ9/ejsS4r7N8xul9lBxpHmzpSY9m2S
	mImMeVTWzf6RAvWOrlbd+w0pzxeJx05Pmzkj4Ju5lfUUeDrQeivhurpDEm/CNgAMy3rz9q
	o+KIWbRR89NNr9BDSAZaoANHgmaj4dk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795986817;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8u2MX8zMiRrvaGCi9t6plJTs+JJ36w5YqQq+DPSXk2k=;
	b=tuIkwp2IvvaJy2xbnYDb6eEo3YvU9ZS+PTkToeiMNSxT08v/PFDetAGsYMiEaEvTJOFqA/
	Q4h70W17BZaBeS4sVVZJ0TVhIVBiDs7ozYlLoI+h5QBUXK4n8uKB+bGcTQp/tjNn5R5zvx
	NSbioy+3fy+EF4z4zbwPBjA51ZRaYy4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kVG4Xz9d;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 473D440505;
	Sun, 29 Nov 2026 21:13:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631C61F00896;
	Sun, 29 Nov 2026 21:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986816;
	bh=8u2MX8zMiRrvaGCi9t6plJTs+JJ36w5YqQq+DPSXk2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kVG4Xz9dbCoe9HGkI91yaELgKGWQgZKCuU5ufrkMnOU7Zw2JI5w+0KK9rJlYS1mTk
	 IjRkU3RuARN1BgC1+IlJVaJZGiMchaQmc5YSxjDHeRnFs+24oi+5NUAvixS3Yw+fHD
	 ts+DqQvHunzcDxuUGv/8Tb1V6JTkA0UYsPMgsfLgfX4P+0qK//nPD2KkkTBwXqVfvd
	 Udk+87TsUOi9vT+2sG5cSgWzXatD3kbxW6Ywoyjz2gBoo40dZThfWdYdvQVqAyxGnT
	 T/u20Z4Drs9rB1p6YJ9WG4t8pC+uJo4V1l39+Ol6KzM7v7MFUvT+Uk3BKoHOh5ZVzy
	 uMuTRbSibPtuw==
Date: Sun, 29 Nov 2026 23:13:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] kho: Report how much handover memory is preserved
 and restored
Message-ID: <awyVeNqmeRoxnnb8@kernel.org>
References: <cover.1795857773.git.chris@chrisdown.name>
 <1b0354d4bd39765d151632c0d7ab38bbae96dffa.1795857773.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1b0354d4bd39765d151632c0d7ab38bbae96dffa.1795857773.git.chris@chrisdown.name>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 51BA740006
X-Stat-Signature: de6t7dfgqcuynn3sm8o95pjaiwm6rbc7
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795986817-318349
X-HE-Meta: U2FsdGVkX1/iq7VR63rnggzPOPDxk8uXyIHjTbnXxTzn+M5/SbY0d123DDi8vOEC1QUH70+KVfZTExIP0LhjqalNIMBdbLYS8/N6WooPqzS7R+qapvKkJkNBwKP4qIpb0gpz30Vkf6gDQj0ehVLGXN4Ft9SnI/KGRwl3m2aWKY7DtEcIpAJcdLuZhrgSztf5LxiHmKUacPFXjEHYcaLyHVMnD96OrubRBjgzgCu/oP+jB4jawkSdUlxVL3LuuybMrvP+jIIxolAeiTDls34RN3pMHKKIGYIi2tCJm99gtRKS0MK/5lxJmZClm2ec64u7WnMALuaatosZXNRsqsamxvclEeXNaxKbaKeMJGnE8KfaJ5ULrX9imo3hiB0VSWCTxnrcVPG94xFNOq5MkoMjoXeC7FhHyWI5tvzwn7JojEGO/PmI5wKD1NwL2nmIC4LChEc2KqjwNY9O/mguuoIpDQTpumXsaxOTw/twQjkGpUJu02oP0oKo5eSbxNZOWmP1fbixZcPlZABM1jCzu/XsAj1b3HFBTOmy1uamjh32TTtInlRxWyfsY22eXf7tOXQ6lX828MVzcJ12Pm2ohWKLjqf9s+iE+Qniq29qxbKuYpnYnQG+6tVwYlCdoTi9Xf16tub2kkNPLSDBKYU7QpcI920jeeaqUxJV/q6JlYL+vN+0pNFOoSiUETpNdBj4Cnx8QpBRCQJQs7JN8v+qXGcco0LPr+Kf7iYWPZ/7Jw3wyAJex6MlBmq3QMH2FwBpFBCwpklOOkZsOqNDniOtK1iyyWvqvEPllOk7ZcwH+4wuWMeTgG7XlwJThhttsntr+Gwe1rvtSpeObMHtARWWv2ShiKRgVE+CKSw0UJiau7zNFMAklxMQOqMXE+aoOGaiJerGMotldYbm51MuONuhJNd/e8h/DefrpL+L079J7tF8EfC+whAx+bP2VTHUjezVawRx0KtDE1rZvff1Yx8Ninm
 vS4sae2W
 cGYLbU2rJ6bFHKbWcePJ5z9CYE6S6f92BwsLTTR8YHNXNHMoDaUyYMaIoG53S9FaX7Q7UlwpmYJgWa5Iw4Xc9OXdcB0ySwxSZpFz9ywD4R+kCImbixIg4XGKxEhAypAirz2vLH8dXfxxsPqYzHoLT1QH9Ar6KFmwIYNpjVVR/R6X56aXfMCxz0FrmRmPfUNsNQXfcP8NeAOLrKSUYx2M/3ldKTltE9W+hsGzGJjy3WqTmCewOdwE3NmRZx0SS4VZAZ74EmzyyaOUHCiHHMm3DbmpW7ag6Btt354giZGB4507wicvHVrIQgg+se7oySuqsfg/3rvkdGiELf3xTLBV3+6Qs6hA8NhKGSnMxobiCCF5keMSsHx8B+gv6ubbGThV1yswi5Ke/lKLzwSs/sIjxfUEE/CCU4ylTwmsKYinTFXBnHTtuHsgvlizIpqC6dw1vwexiX0ewmgsVCDXN5+yXKNKvkTu+tYPBZQoRYYDxDpYbnu1PwTEdnCb2GBudX9gEJly8d91onOcW7ly4H5InYHjrr4KIU/sbZxZC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 10:27:40AM -0800, Chris Down wrote:
> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> All preserved memory is reserved in kho_preserved_memory_reserve(), and
> everything restored through KHO goes through kho_restore_page(), so KHO
> can count both easily. Let's add preserved_size and restored_size, in
> bytes, to /sys/kernel/kho/incoming/.
> 
> For example, after a live update preserving a 64 MiB memfd:
> 
>                      preserved_size  restored_size
>     before retrieval       67403776           8192
>     after finish           67403776       67395584
> 
> The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho  | 10 ++++++++++
>  Documentation/admin-guide/mm/kho.rst        |  3 +++
>  kernel/liveupdate/kexec_handover.c          | 15 +++++++++++++++
>  kernel/liveupdate/kexec_handover_internal.h |  2 ++
>  kernel/liveupdate/kho_sysfs.c               | 16 ++++++++++++++++
>  5 files changed, 46 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> index 21488e35d1f3..a8251d663ce6 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-kho
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -9,3 +9,13 @@ Description:	read only
>  		           the walk of its preserved memory map.
>  		"failed"   The kernel rejected the handover.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/kho/incoming/preserved_size
> +What:		/sys/kernel/kho/incoming/restored_size
> +Date:		Nov 2026
> +Contact:	kexec@lists.infradead.org
> +Description:	read only
> +		Bytes preserved by the previous kernel and bytes restored
> +		through KHO, respectively. Both are 0 unless the incoming
> +		state is "revived".
> +Users:		system monitoring
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 8810813a5d0a..a12c1398eff2 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -87,6 +87,9 @@ sysfs Interfaces
>  ``/sys/kernel/kho/incoming/state``
>      Status of the incoming KHO handover.
>  
> +``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
> +    Bytes preserved by the previous kernel and bytes restored through KHO.
> +
>  See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
>  
>  debugfs Interfaces
> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
> index aff96aa401f8..5d9b724ab754 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c
> @@ -103,6 +103,8 @@ struct kho_in {
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
>  	enum kho_incoming_state state;
> +	unsigned long preserved_pages;
> +	atomic_long_t restored_pages;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
> @@ -545,6 +547,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
>  		kho_init_pages(page, nr_pages);
>  
>  	adjust_managed_page_count(page, nr_pages);
> +	atomic_long_add(nr_pages, &kho_in.restored_pages);
>  	return page;
>  }
>  
> @@ -636,6 +639,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
>  	info.magic = KHO_PAGE_MAGIC;
>  	info.order = order;
>  	page->private = info.page_private;
> +	kho_in.preserved_pages += 1UL << order;
>  
>  	return 0;
>  }
> @@ -1746,6 +1750,7 @@ err:
>  	kho_in.fdt_phys = 0;
>  	kho_in.radix_tree.root = NULL;
>  	kho_in.state = KHO_INCOMING_FAILED;
> +	kho_in.preserved_pages = 0;

I'm not sure we need to reset that if kho_mem_retrieve() fails. The memory
is still preserved by the previous kernel.

>  }
>  
>  static __init int kho_out_fdt_setup(void)
> @@ -1777,6 +1782,16 @@ enum kho_incoming_state kho_in_state(void)
>  	return kho_in.state;
>  }
>  
> +u64 kho_in_preserved_size(void)
> +{
> +	return (u64)kho_in.preserved_pages << PAGE_SHIFT;

Any reason to declare .reserved_pages as unsigned long and cast here?
And since KHO depends on CONFIG_64BIT, why do we need to return u64
here?

I don't mind either, but let's remove the casting :)

> +}
> +
> +u64 kho_in_restored_size(void)
> +{
> +	return (u64)atomic_long_read(&kho_in.restored_pages) << PAGE_SHIFT;

I'd add a local variable to make this clearer.

> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;

-- 
Sincerely yours,
Mike.

