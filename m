Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E788606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SdiQJcSO
Received: by kanga.kvack.org (Postfix)
	id 54B766B05BB; Wed, 30 Dec 2026 04:24:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D4DF6B05BC; Wed, 30 Dec 2026 04:24:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C4A26B05BD; Wed, 30 Dec 2026 04:24:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BF0426B05BB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:24:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 37E25160AAA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:24:46 +0000 (UTC)
X-FDA: 85600114572.23.1665CF8
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6BCB6C0008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:24:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=SdiQJcSO;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622684;
	b=XCQkD4Tg+UCHyXgVOH4UCv8DoaBkFeEJjAftKC7rVd12wyLEWvZrm7mTy2X0YJ6TGtNuhz
	KCXIK4SWSHRnRmu3Y0pJ/omqJPD0mP5iS+Dy+HuHOV4TnvukezIBMxmfBU9lBk3VjOtQpY
	QF7bppi8eqHXJAaPRxBDbdFIphg9aoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
	b=RkQ3Lyjp+pouzC+/xtDdleDmdrudsVz9KFqDfXEJTbebyRN+tjRxPbBqmjZQtzk6OleV6B
	+o/x/4AYZKTOFkx5XLH/QVL5byy0F9Hz5133b6oP58pWcyrp2+HCri4+kuSDxf1vPuxx+/
	tcqJwZ8TpLpnnfcXDwDDxk0nmzQAC2I=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=SdiQJcSO;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
	b=SdiQJcSObSWrsptZMthVF/+5bu+Rc1gDDEtxHVFQ7JvqUgS4fQw6O59HoLXf4AewJRxw4Q
	vG8EYGHALGOSCbLjqQbRQlgtoP6rRhYgHVHjb12pM7SPeb0Oou3jI1Q5oY32REq5NE7Hev
	CUsjjRKOiHNbkkH0ESX5NjD+D1PiSnk=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-163-nU_dkthBNtODGdjtgY5V1w-1; Wed, 30 Dec 2026 09:24:40 +0000
X-MC-Unique: nU_dkthBNtODGdjtgY5V1w-1
X-Mimecast-MFC-AGG-ID: nU_dkthBNtODGdjtgY5V1w_1798622679
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2276936b2so3605730b3a.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:24:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622679; x=1799227479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
        b=fBbRDHh+VyXMiTkZkSiXAJJe0vlym4Kl4ILw5E4gd8Sdt/1m4b+lAGibFvmUiwx0Gh
         SkYpTVgg+O6tph0PufJ1DAiV1kLMqXkaxjnwMqw+Ormc2x2pbTmVquZT+oXXb+QH/r1r
         WyVL6mxwa9vd4aOKDHp5hC7T8gwKGHJhl7YkmFQIPvE5U0zqmPbS/8Vv80ttKE5mJPgD
         9ij+CgdfEY0N4lAcHnfEHS5RzfxVu67JK6hTQp5sLF/LWNXWGyvgHi5xQ2RSfTyJRMna
         IpENg/zuj88WV4GCAIlizy2lOItqN6JewbP3fPoUDDkVedu4xj5to01Ra27kzA2yaPUl
         6lhg==
X-Forwarded-Encrypted: i=1; AL+hErEJjkZnmfdkvc61ZK2mGrICe5xC+KUeBXBzm/8hpmJ/31J0njYheqlGmuuql34BYnzq8ER6IkidAA==@kvack.org
X-Gm-Message-State: AB4q+uEI0/OcEqdJfV9agY/RXiWfxurJCIvGp/vlhuqBSos27ydgO//t
	iKJncXr01ISZXlp6LaB7l6f+9EdclTERTw63ln2IUgG5KxDPx2Zhsc9r9t8oJaIaWonHyD9Tzf8
	/slndvzlSCh1lH8N12hAl1KyBaIVhMi/MNDXytwNqsVo+wubDHkVo
X-Gm-Gg: AZFdTZcIupOjaY2A2mq8gLObKfxdyCmDTtJBeUkeQvBAGM9/UrElE6OVjtdRfACV9iP
	OsLvF7oJpjTELX/FPWKKdm2Tlc5omyzgVrctt7JApx93HjDeqF0cRGJVEfeuhIxpNaeTQN3Y25D
	b+S9xmUzqJ2LAEmNcYnmbdxfpHRx8LLEnnU8TSRxXw/KpmhnsPyDbYQGWkdtDQPKi/gj/9ZCrGV
	+NIpsEYLRvMVAcEBr+2UQLeFWokvx+S3Ty5RMzeFk8qylqQoj6HzZrChJU1zJBFvrshZMs99g/4
	A2ZSTW2SAgXDeoDbfTzFmk6zOrq9+FnGAxp9mX0VJqKb6hs/G7rKxpJf3xGahM9tdsH6TSe2NsV
	IzO4fRaJGsT2ctWZ35mislE/xfysyQ5W7MLcl7vc78Y2M7KRfvPyxvyqZ+ycgtGBqQOpZjnB2Dd
	fGfYCYb7A1uOrBQr6rvObl/KB2aZlCcE2AAZvG7PS6rUL9uHQByJ5AnIk=
X-Received: by 2002:a05:6a00:4145:b0:8f2:37fa:dfa8 with SMTP id d2e1a72fcca58-8f274d70fd8mr20304937b3a.28.1798622679057;
        Wed, 30 Dec 2026 01:24:39 -0800 (PST)
X-Received: by 2002:a05:6a00:4145:b0:8f2:37fa:dfa8 with SMTP id d2e1a72fcca58-8f274d70fd8mr20304923b3a.28.1798622678574;
        Wed, 30 Dec 2026 01:24:38 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm24420348b3a.9.2026.12.30.01.24.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:24:37 -0800 (PST)
Message-ID: <93342f1f-40df-4753-9142-1a7cec41f52a@redhat.com>
Date: Wed, 30 Dec 2026 14:54:28 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/8] kho: report how much handover memory is preserved
 and restored
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XBFB1Paq_2pNSwxQKGJ_Yvl2aJ4OAhBYuomwJ5U_ZW0_1798622679
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: atg8euf4ki8sb7kdmbggbfebjr4q4k44
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 6BCB6C0008
X-HE-Tag: 1798622683-665087
X-HE-Meta: U2FsdGVkX19Ktmdlc8/V1aHWrz3jO8BqwnMF42IID2zLKCAZQJT0OJlNen1o8vIYXvcAMzo8O32Ymjg93yyjte4oSzZlZimzm5y4UXOEpDvGR0hk4xcczRGlagTl4uGtuo7DGourCf2b1vDit7QwfyH+ps5/tJUC0heA6a1CoFgBtDy5+G8JCyfXeAopsGHzExDjls/1sjporLdzWzi6VIa4McSEgF2/EG+bNeHvfkBw8qtwkcetIztrt7CES3fJ+XCXt1ni7lS1pwFDBF1ujBDpNdLMhvt/X1Yhuqpjo1FkTOQXl8nqY3P7KOe2vWLDah3gr6eNxaBpGXq3Jta/3dkwwmpe64C8XjFQJrhkTbniLg+6wPJvXV/5s3bsPDUrURE6yDf9bCb5ugp0DzqrSUavkVSxYKrA4XygOqtRCnIVPmdHu7M1RBeljnMAv8kod9jZyFTZrDC26mFXLzi4I4Z+Mrk6faE2RAk+d8g7fc2+lWSKjAb3nBCBrcz6/n9siLsE+UpzdaugPSv7wC3TDpVLa3zvF/+BKy4W4mtsyavIj1XlYtSINOF+7fXJYroP8pTmcC0KmED+7/oSBWSLc24FFT5i6TZhhI1VRW/x4PsVxhCeFDBnxKVaSe5SvgQY3xmFT+/6HmyaeLqGmaeFxut2XcDBgttd4XWRcgAu6RNOJmL0d5tsCy4ANFMLArAzxFd3veAfImQ8iRsd5tks1Gbe9L2CV5AdxedYC4PIKdLoNB2P0kxhH5LtLisMw2b1CkblUlzlWodhfwTC8l271Q01f+5XFUlN53K9oQ22nQFYjeVRVYJ08r52s9qlzKY+O3QCihLZeclfUTyAYEcZ9g74wQTLa6Cj8j+/OllUJyzIJzpTfTPPehgxlIPitIKWmSi7clSaqQUY5gO4roryYRbFyXgLE7cw+vvSb/HrybDd8zz5AXR6jYsbsRKOx8VI0PehdlPvaYmXRPqRCRO
 V8ImhxpX
 qVRn+LER/POOJ0ooqUkeIkUTOIaZkDxzXkjADQU00QfS2oRL8eD1P/pfxAKwtQ0nL4zFamVcJZnwzhjFpeDXpcg2COi9815Enz1wY18ozBvK4Mkv3YLtPw8djmgJwHyuSUp+SwTTm7RfsvUJlG8Rk0mNFNsnP1EUWv+z7ZkgHX+4kSQQtzGusXesXeeaWXIdYnwrVjYqrP8zxVJz99Eh89o2ORpxK/jQmBs5V0N+bHaAjpO5Zr03XaMHHu1x6w+RfR9Lv9Cv6os5Nszr5jzNPxZ9yKI6S/be/GQQIH0brt1oaSwL42LxmvVWmsxIcyHnhVasyz0YK85NyxgpAltH2Ueamx75Rcc0lucv+CktJGhgQ844/lLPmnPWjlVRZG2zOH7rvMz/64IdoN6Wjx5mbIqSeEJGglfMARMhiMvagzQgv6ZD0B5ic+qALa8pAop6s6h8yTNknY5e5CqBzrJRL3wRFrn3T0F2Kz4CYARM5HTZZXwE5KFj2DUGYdM5lmhv7xr4870hk86GgNqPmwbqu9QckCVNAKsraCcHAbF0jAhxxoYkXFMhCHB4I9Pilc0FIdw6BDy2r6LvJAklEs8KQLHJfzYa5QKriU4YY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> All preserved memory is reserved in kho_preserved_memory_reserve(), and
> everything restored through KHO goes through kho_restore_page(), so KHO
> can count both easily. Add preserved_size and restored_size, in bytes,
> to /sys/kernel/kho/incoming/.
> 
> For example, after a live update preserving a 64 MiB memfd:
> 
>                      preserved_size  restored_size
>     before retrieval       67403776           8192
>     after finish           67403776       67395584
> 
> The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
> reserve_mem regions are also used in place, so only count them in
> preserved_size.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-kho | 20 ++++++++++++++++++++
>  Documentation/admin-guide/mm/kho.rst       |  3 +++
>  kernel/liveupdate/kho_core.c               | 17 +++++++++++++++++
>  kernel/liveupdate/kho_internal.h           |  2 ++
>  kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
>  5 files changed, 58 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> index a535a394ef44..c2123859d3f8 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-kho
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -9,3 +9,23 @@ Description:	read only
>  		  the preserved memory.
>  		- "failed": The kernel rejected the handover.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/kho/incoming/preserved_size
> +What:		/sys/kernel/kho/incoming/restored_size
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Bytes preserved by the previous kernel and bytes restored
> +		through KHO, respectively. restored_size includes memory
> +		that was freed after it was restored.
> +
> +		Both are 0 if no handover was passed or it failed before
> +		any memory was reserved. If the handover failed while the
> +		preserved memory map was being walked, preserved_size
> +		counts the memory reserved before the failure, which stays
> +		reserved.
> +
> +		Memory that is used in place rather than restored, such
> +		as a reserve_mem region, is counted in preserved_size but
> +		never in restored_size.
> +Users:		system monitoring
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 51ecf29599b8..d278d1372ed4 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -100,6 +100,9 @@ sysfs Interfaces
>  ``/sys/kernel/kho/incoming/state``
>      Status of the incoming KHO handover.
>  
> +``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
> +    Bytes preserved by the previous kernel and bytes restored through KHO.
> +
>  See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
>  
>  debugfs Interfaces
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 4031d6fd523a..75d03302908c 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -10,6 +10,7 @@
>  
>  #define pr_fmt(fmt) "KHO: " fmt
>  
> +#include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/cma.h>
>  #include <linux/crash_dump.h>
> @@ -103,6 +104,8 @@ struct kho_in {
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
>  	enum kho_incoming_state state;
> +	unsigned long preserved_pages;
> +	atomic_long_t restored_pages;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
> @@ -546,6 +549,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
>  		kho_init_pages(page, nr_pages);
>  
>  	adjust_managed_page_count(page, nr_pages);
> +	atomic_long_add(nr_pages, &kho_in.restored_pages);
>  	return page;
>  }
>  
> @@ -636,6 +640,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
>  	err = memblock_reserve(phys, sz);
>  	if (err)
>  		return err;
> +	kho_in.preserved_pages += 1UL << order;
>  
>  	err = memblock_reserved_mark_noinit(phys, sz);
>  	if (err)
> @@ -1789,6 +1794,18 @@ enum kho_incoming_state kho_in_state(void)
>  	return kho_in.state;
>  }
>  
> +unsigned long kho_in_preserved_size(void)
> +{
> +	return kho_in.preserved_pages << PAGE_SHIFT;
> +}
> +
> +unsigned long kho_in_restored_size(void)
> +{
> +	unsigned long pages = atomic_long_read(&kho_in.restored_pages);
> +
> +	return pages << PAGE_SHIFT;
> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;
> diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
> index 7ca0338cce4a..3502b76ff8ff 100644
> --- a/kernel/liveupdate/kho_internal.h
> +++ b/kernel/liveupdate/kho_internal.h
> @@ -29,6 +29,8 @@ enum kho_incoming_state {
>  };
>  
>  enum kho_incoming_state kho_in_state(void);
> +unsigned long kho_in_preserved_size(void);
> +unsigned long kho_in_restored_size(void);
>  
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  void kho_debugfs_init(void);
> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> index ca6d17233117..3d41f87e9ff4 100644
> --- a/kernel/liveupdate/kho_sysfs.c
> +++ b/kernel/liveupdate/kho_sysfs.c
> @@ -22,8 +22,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t preserved_size_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%lu\n", kho_in_preserved_size());
> +}
> +static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
> +
> +static ssize_t restored_size_show(struct kobject *kobj,
> +				  struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%lu\n", kho_in_restored_size());
> +}
> +static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&preserved_size_attr.attr,
> +	&restored_size_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya


