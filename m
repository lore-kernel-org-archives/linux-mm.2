Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6ABAF606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwRqCcbn
Received: by kanga.kvack.org (Postfix)
	id 5686E6B00EF; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 540236B05B1; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47D696B05B2; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DA6546B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:46:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DE845160CFC
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:46:06 +0000 (UTC)
X-FDA: 85536361932.19.C4D7F62
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 426D210000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:46:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UwRqCcbn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797104765;
	b=sKERo+3Ky/uV9ZSJKs/bGWhAnHr/hdaJUHTwXAO1V4MVJzwdkI7bW9zFUhqAIQo8hty5yW
	puM+xAVrqb87Tvs6WPifXNsqhDLd74GfUkl82gCTxW57kMHeq29w1vLXw+dvOuor3XEgIi
	FVYmfaq4VRuqRbTzeau8PuYMgrHl0Ak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797104765;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rkH9TEHPcebBPK6gAyu1kdbyEOx4gENU0atU7X8eEV8=;
	b=zITn4T5sy5SrYCXg14Wueb0UosXZopxydB2XgUWU3H8tCNTV83TV+zDeT2goURtPnkNT4N
	tkrQJyIZrTm1KcooaVGImtFgtq+/Yf6v6CZQwWOpPBOKc/LCvBzHDWyvI4L4RxDbWFyjMX
	c9ljO6v9il3rirfK3viryTBp8G3yPRY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UwRqCcbn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFD1E60A63;
	Sat, 12 Dec 2026 19:46:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5608A1F00936;
	Sat, 12 Dec 2026 19:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104764;
	bh=rkH9TEHPcebBPK6gAyu1kdbyEOx4gENU0atU7X8eEV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UwRqCcbnnBT1eq5hK8DRDIphbYGb8QZNtjr1EzWHqOb2T3J+ZUGvkJZTF3p1Ujd0t
	 innQATIjDvommRkcSvnMc1XoUFppOjLcXbqtl1ClriTvtp4ay3qsstvrtnSoYNSJgt
	 njbkb+C7e7wsRUA0EVQm75akaLOpzf8ikzDcJ8M1Q1IRtoI7HcwmrfW1Zuziezvt+b
	 rlYEtXo29IF4ya5zfhcyFXzRNRRyCu4OqV63e1175QuXcsatQXlbNLbsIw5jRGL3G1
	 QLnndFtpHtVND7qbjN2a5mVqUykgjAwMPs8trbS+siK1Bt9vh3dyWd1geXJYm+NQ1K
	 rWsJ+T1zeYstA==
Message-ID: <sashiko-outbox-265975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm: Introduce vma_can_zero_tags() abstraction
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Hugh Dickins" <hughd@google.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Ryan Roberts" <ryan.roberts@arm.com>
Cc: "Will Deacon" <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-2-7503207c0d31@google.com>
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
 <20261211-mm-zero-thp-tags-with-data-v1-2-7503207c0d31@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:46:02 +0000
X-Stat-Signature: so4t4qdos3s15gpz88tc7nugq7ji49w5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 426D210000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797104765-722552
X-HE-Meta: U2FsdGVkX18UY2qqcCMwLr1e0qzym+MlNBCeTKw4YMhVwaUG4Q4OeZu/7EA4JDUuhw6iNhkUqBOJGFKecZCLjEzGJ6KS9KgllzdTy8y03A+rlsqSFvv1LMJnpoQoB8lpt50Gf6loPsNwTVeM2mhrhcLHNo3Xar9tabv0NP49FeYxc/RNKnCkLNSforF/fppdjWAGsVz4WaL7HlVdKsr0EFdvtfBUZTSqGfbuFlfi+8mQs1Xi80KgX/sn3Bi1YVCXGfInFmqARShtwsJOegp+lao9V0d4FOI5OgAzCkEo+n8lCt+9u2DJ0P91FhghPPAKg2mY+nWTMnG2wy86Eos2bWMISj/ucj6JsKU+KipOUUcWif0rYJE25Q87xkavfhlT19k8fu2Fdztw3ebjnBIuJ2y6o2iRa3d/gdikx7UTjGB8bHkZRYA5j0sm5xOfhf+toEwI+7Hnm8dL2wUMktKBrmvugNx601cNf+oxHUfdY9gpRElfj+ULqgbhE9T3LXXUUDSpjsaApdDCi2yjEKA1+rIeN+dbMRD+7XYHcoLzdhA04X7qwxhzC9Khk6R/BLfqO5Zdu3kyVQ1Wkv71/+ESlZuzhXRB4ZdAVSFJNyTISdiR9nvtDbAuSVsKuI9bV4a9O1DupTwJQ/6YVKiOFR46K8MFuFHjNHWUvOxTG15E++ppcwLNsawfmla0u4+ruOE9jlordRgTABFKB4FeHrt8H3iUtXZXOzFsPE+Zukc/iAXdrZL0Cu0Oziu/W9CfPrXfmpOh2xXdfToujRCx6JQQwFJolaMSjVqgYTP1d54+R4NFAynq8GexctkkT6HsS59Nwo2rIoUZRdaVRvifDHIbOb1mn2CHL30Db7KAzafnDnHDwhzE4S7rY9iMt6L/Z1FOpmvhKxmRzssE9oc7mpmQ5l8kiOZuZ8W7TAnK5LoM94Geu5P7SmYz4qgtFevXppYKyxE+Dpj6JXAplcmIPPl
 /5MAWO+s
 Y+gGPRMQsmSY6S5FCoGI/kGxVp/0hbiP/YHbqDVf3YJZk5KKs4ysdQj29WCaqE7rIAx+6Vl1egOMD2+VPFWNbD7cNT9Uui8lA8pxTsLJM/awOH4L8vJhTjc8umPOgRxDiLyoMW6Yvj93q3ze92ZnbfqP8KYDkGUqGg0AbYiKGDmRZ1i4WL2sN18m9925Z5SIXyew94RoJw2QLsjiQR5C4X5ciU4HRSvoYtcnTfWUEChqyZ5uaiDH18rlP7kSnCbopsJ9QBSjMEiVjhyx8IvGhU2ICl2LYjEI8MEwFIla8ATf9Nl577TUGIYqNyRFPZfnegxaBQ248FG60s/iyQ3nm9NNFagMBViFgdxX6tcKHLE5/LwWzA+f3PbjvZiJFyGzKaa47ow2c7OVd2kfdyEhNwldMXRdZjh7AzeOqc6pyEKXzBzWY9SAFCFMT9nKZl39S7dU/0i+DxDRrq+rxZZaMDSW6VPnXZiupZ8uYwtpX1D6HtlmepK3oDOwIaX9r8whFCFd4daxcIl8jHSZOpvqIKv34D/eJCelpBl7J+0LkoQKioN6nSu9hTpaAHP81suNU0+vq/roaxbu7kdRSzyvI7blqdZyLdAxX9cc3+0M7RFkrkBPelZ7T8rwbBG3wgCmkpm8EWKKiIyFw1hv4LB1pF3s6p6JHTwbyN5ZJ4T6fyVnwt4JuLrCAeKCpuDmsj4O99oUGgNzQLvii66TGRhn+XbCH1c7MlpRmMZi5dZnTPrtSZXD+QFcUG1+G7uLIAMVzMOMlaYKXX6aqOOFo+iuFHwfHw9QFpGWB9iEqTbauGx3J7oKO48WJH7snzfzJF8nSGwsc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: vma_can_zero_tags() uses deprecated vm_flags instead of
  vma_flags_t
--

commit 9a9bd3bca8304e02f58b361a5be1ff748408a499
Author: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

mm: Introduce vma_can_zero_tags() abstraction

This commit introduces the vma_can_zero_tags() helper in include/linux/mm.h
to abstract the VM_MTE check and uses it in vma_alloc_zeroed_movable_folio(=
).

> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index c7d4128102da7..e61bec947e335 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -1601,6 +1601,12 @@ static inline bool vma_is_accessible(const struct =
vm_area_struct *vma)
>  	return vma->vm_flags & VM_ACCESS_FLAGS;
>  }
> =20
> +/* Indicate if the VMA supports its tags being zeroed during allocation.=
 */
> +static inline bool vma_can_zero_tags(const struct vm_area_struct *vma)
> +{
> +	return vma->vm_flags & VM_MTE;
> +}

[Severity: Low]
Should vma_can_zero_tags() use vma_test_single_mask(vma, VMA_MTE) instead of
reading vma->vm_flags directly?

struct vm_area_struct marks vm_flags as temporary during the vma_flags_t
conversion and directs new helpers to use vma_flags_xxx().  Defining VMA_MTE
as mk_vma_flags(VMA_MTE_BIT) under CONFIG_ARM64_MTE and EMPTY_VMA_FLAGS
otherwise would match sibling helpers and avoid a new user of vm_flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mm-zero-th=
p-tags-with-data-v1-0-7503207c0d31@google.com?part=3D2

