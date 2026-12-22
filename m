Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57A49606A686
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbyy2hFG
Received: by kanga.kvack.org (Postfix)
	id 5F0E66B05B8; Mon, 21 Dec 2026 23:22:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C8C66B05B9; Mon, 21 Dec 2026 23:22:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F3A96B05BA; Mon, 21 Dec 2026 23:22:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1959D6B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:22:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 84611A00FF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:53 +0000 (UTC)
X-FDA: 85570323426.04.850152F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id A709B40008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:51 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kbyy2hFG;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797913371;
	b=XiVJDHCSadZvt+J4aZR41oHUOoQNaJrQKo9wx00tGvUCHVjjxykzYFlAvMJV527LuGdnmS
	bDkAW793UGFZhwRzG4zA5R+4FSakk9VKf772L21D+EJ1I9RtShUcYoljloymuFxmZsYmRa
	cBCYXkpcCR4X/+bH8YjX+MGb+liOWz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797913371;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ceXx0YCQVY8t2BAj7oHXcS/ZyQbv1Lj3Z3sKAg8HRaY=;
	b=w5lM6wy9HUOkOMrA/BRhwtvhznZCaP9XrqW3M2JKW/duX5fX3M3kebEhi+gDjyLB1mG+ML
	JS84ddxDExzMrS7R29rD5zLFbZi8fe2QIsy09O+ypmM9wFwBG94gUxLSeaoucqlUeZbkrp
	XT/kkV8bkzg28rYS+UXR9/UgiYZLRxI=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kbyy2hFG;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00E3244D61;
	Tue, 22 Dec 2026 04:22:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6D71F000D9;
	Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913370;
	bh=ceXx0YCQVY8t2BAj7oHXcS/ZyQbv1Lj3Z3sKAg8HRaY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Kbyy2hFGEIru/QRLEwBL07MvJfiqtL9tTGw+R6VhdAogxIVbO4MKq/7vslyYWUx8f
	 fUOlxQLkfa8Sp9bHAbMUnryLsDAOCMgBavp9n1z4I2+vykP23S504g3uPqvktXmgyF
	 RDwzZ8zGIZAARBkN3FwOeqsEgcTFaVIhKN4uQq0CQY3hjTJzqfBl1S+Esl6CtEa+hX
	 i/jlZaQrs2L1PevjGjekIuZsJuQXouRyVcEw9qXMyFfUfSEpcfqmBhGnR/HLjQk4C7
	 ugCkM40tDTZ0k8rpuLKYKZ1ScoGM1xH/+YMw95lRFiNvVFHPcT0KpokIJi2qoi+bho
	 suSwGZjHqZIJw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 05/27] PCI: liveupdate: Add helpers to preserve
 struct pci_saved_state
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-6-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-6-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334516.2593083.5574882475778515933.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=898; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=SiYT8QmZ+i978JTD4HQcbr6xBncLjobpFdnK+luWl5g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsJzHkMh9vFLptb9M3Kwgv4Dr6+HKqYYCgW8
 roBFRqHtsuJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CQAKCRC7dyhM23N6
 3gugD/49XJSF7nj0+XAnrwFM2don9exi/WCiFvSc3/CpZnEGwRgfOeeu332/ZqWFDrzjaDolPKA
 WRUy9niv3Trqx3SDYh57pI5czdVSDVCGTPQ6htjj8e2J2gP7qkRjL7Uz+2y2Fqoblrwbv49g8W/
 LtACcrfxFMDjrilz5MNwkcyQHV5s2RE09BbqYxcoRbE7GnJ0S736iu+zxhDrZQIrunhajrUgfX/
 TmGq6OH0/4cCUqbAHCfBIDnUzaHTPEiVcKlbPalDUc3MHdXdakxxzhdyLjipYyrD60Jil3x7Qxw
 V1agkaM732Lp2UnGDyu49UN7mghO2deTXxer8HbDbh0xbIIe2Xj/U5MLAVnRoMCOFjpPSQE97Ix
 ToPiMdi7KD4sCWGMmy15utAn9iF1gGqt3nIxlGZ+6QFFYPmNbbekC+I9s6Ws/GPcpG770dDBFtK
 j3vVafVBPWGR4UJgMWN40IB0C14ATFhfYVzLclQqRvJS0eeK2fgkOmHt144UqUSDwIsQefgh8Cn
 fD8SSxYGVj4x6ylZ7ut+MxSuwqen6XMR2HFejPItV1T6og0S2Rf7D/aeGR/Ya2rBcH8Q7nZvSNN
 4bt9Nx55GSN8ciUbmvrG6cWI9s2TVPpKV5pSb84aPAPIojXJu+MrmhkH/8W3vUz5aa3aHPKrj44
 F/OLXfTDbyITXaQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A709B40008
X-Rspam-User:
X-Stat-Signature: hcbym8fnxrkc7cdkrm7s1xrdj3ganzey
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797913371-915098
X-HE-Meta: U2FsdGVkX194073UcAhkuDyN5krX0G+fP0ZQuJIPKF3WgGuAd28j1jWT+VFM+7NZl8vsWwJpQvhKszl6nSnF87vMEVVRnt+s0k7Dv363Y2bY57TOV3zGF8YHleZ4R5ZphVcHE8r+kURuWQ5dNqs0JAKpXICUMl4EGXBnZV/61F8fqWTm8q3OtuVH7lzMCpKYwggNb6q5ZhnnKzgauLzpaHxmHVQYBPVvdct2IvrL/Ivg9VLJgGTnYL5U1TgSygopk8d5i5WXWvhzAKH+ZarNk+JNKxfYVr/S+CQKO/ty/VfsS1rtI8g18wurX7MkSR6cyg1iRDez2NyWhbWoXBAB5SzqR0pntSjFORIZtqI860ncdGn1iN3Llvrbm06IENgecGEdOYVUTvNvQT6TuykDD/qHj2OkeQV3oo4dfD4vC2t1N1eUNCsyPWnfKw9kdI/YPK7D8TuHbg1FKXGmOt23nwLDUEfjC+OILRC3KO6T7DNmj4oEm0kCtK7JWKMeQvTxEfSbuRnonRQ4KK0OpiYDL3VZLvMRMPfoKJWGRnf6vMofgpa+uRS1REkyp82D53i2WPK9h0PE8l8sfIMqPPqbUSUY2hqxnsKNOrO6q5nZlC2om5+rH7LUwGRLnNnbI1RrpW6qIJfjJ1q39Gg2eKSKYcMvUMTvYWT+TC3uv39RnLYE4CBRIOiyUTN7JIbhzuqXmfldrluKC03NEr7MQ5E2+4sjWbr/rMilSo41QbV5BIt3/lNAuRo0AtD4OXYldq132VyGsHyVwQ6cKxE/dxvMZMBNO7Yod9sDe4jm0ABrb+lSPeQz7dPo3vibRCs5KOQZqjtQ3f/gFJhiEZN8QX89s8P3dwA3vSUzFpBdgZk2YcvDqlrTX6Dt8kQ6z9LBbRRT2y/qo4mH9we1QjbLTUzoV0k0mKMA/C0otj737M20XAn4aooKYORpzrIbao/Y2KF9gWC4L/9FQvv1JJnbZM8
 qrZo91MA
 cVCGEq7OpU9Lex8T7JO90s2aAp4yRm2uvUkpP/RIEUS8XR9F/W9FtNygtwDzPeH+zmh7O6fLJPTaFtqGWiIKVtt2YqwiSiJvTJg+H84/Imut53FRZ31mognW0lnV6iFnDMKd32Ia6pWwxiLdKIHK+a3/MDWvvxH8LLrMABDpwPszPl/j7yxwdTT6KyJOtI8iSZdazN5ZrPw1UmNZ7xOommvreh0G3JoMkv0NVQXIczFUWEvs7S7ebiWBjl1bvofRxTyMLXnbBNPufMvx2jdhO7aSmrUWT7e7uK2u68VypvPPi1cY+OjRQbozCYjnfUhwHJle7I9729N4AV+OWFAjekqXj3fzLoCVgAOr9MPKrwtjZPdXjGNS0yBdsa9DviOEdma1Uot9oNIuFa+TAPM+70v0X39eH1u8VqWCk238r5U/FLxX7Slx0rAORnO6txQA//OgZw4Y+O1cKUvPz3aYBlRwXWYHxrdSaRuiYhgFNb+lkXWqHE4sEhB/itprW6Kj7Dp4vYN33fqtqqc2MpuafhnYHedwOzDY7fPTg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:34 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Drivers that keep a device running across Live Update need to hand the
> state they captured with pci_store_saved_state() to the next kernel,
> since the next kernel never sees the device in that state. VFIO, for
> example, captures it at first open and uses it to restore the device
> when the last user closes it.
> 
> struct pci_saved_state is private to the PCI core and its in-memory
> layout is not a stable ABI. Add helpers to serialize it into a
> caller-provided buffer and rebuild it in the next kernel with a stable
> struct pci_saved_state_ser ABI. Using caller-provided buffers allows
> drivers to embed the serialized saved state directly in their own
> KHO-preserved data with a single allocation and lifetime.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


