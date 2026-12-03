Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AE5D606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPB7rl24
Received: by kanga.kvack.org (Postfix)
	id 3215E6B05B1; Thu,  3 Dec 2026 16:22:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D1776B05B2; Thu,  3 Dec 2026 16:22:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E7CB6B05B3; Thu,  3 Dec 2026 16:22:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9EFBC6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:22:08 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 28994160143
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:22:08 +0000 (UTC)
X-FDA: 85503944736.15.43D15A7
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	by imf18.hostedemail.com (Postfix) with ESMTP id 983141C000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:22:05 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XPB7rl24;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796332926;
	b=nve9TRRuT+wqB06Sb+iIZ6BV8G7ZS6Q9GOh+wDn2e/m7jiVZP0WPZtE3r26KG7jYBFJzp2
	FjYc6WGgbWaWNashbtP+tbyTHmWWOKo/Pncs0mIn6z6HkcLHF4oBFfisc9ATUUzihD7xMk
	9viEXwgPQPCCrIz4RHNkcVsJ2bXR9b0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796332926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Dfr309PJPVKd2zeZJhB7/c6i3XmqHvnRITImPTLFPI=;
	b=5FOf7vNUsW0Hadmh01cgkGq6ptl8VZmbDRbUo4PEiV+RZXk8NuFxsJ9pzFD+LPvVtX4Cp2
	sLpiDbgy+tzVssRImiFUDgujCGK2N1bIm0K6utYwSrCvpHqIvfxwWnEnk3CkuXHlpzQXpv
	2sAitdLuCe2zbHgzreyHQb7t34KwdVI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XPB7rl24;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796332926; x=1827868926;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/Dfr309PJPVKd2zeZJhB7/c6i3XmqHvnRITImPTLFPI=;
  b=XPB7rl242bkpjrjC+mGjdgW+TTHoQ+JkAxBYMO0hu3uYVIVAuuUuXz07
   cAJDhjNcAL2QG31LNcRFxS19HYy4gU2S3Alln/u4O5eqyNN+TzKhWMa9T
   AbwDD9XNMjVT70wJOojGT8G6WTV6sl1N1jX13FHooEUxhlKKvvlKqOFGM
   mdltsSP6oDT/+F1+tEMSKD+w9gDXqXBnJb/6AxRCjx1jJbsqxqtn30oJx
   jfI4qW7MNpgccFBjqv3Rnsn67DGVK77lxpXcU4Gg1Ptf1I6V0ITLVnCJT
   VifSonv2D6UdmIJg0c/ARxM6gUqnPgfTINu2avqoMuApGbf2HE2Y+R7e6
   A==;
X-CSE-ConnectionGUID: IfcGOZpHQqSCvn8mgVmGvg==
X-CSE-MsgGUID: yA4gFxDIS4udbM5QAi19LA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5245214"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5245214"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:22:04 -0800
X-CSE-ConnectionGUID: 4kE91rjTQNCBxVQmogjUTg==
X-CSE-MsgGUID: B31+N9vDTu+cqTr41z1LeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14484204"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 13:22:05 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	dmaengine@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 08/10] dmaengine: reintroduce DMA_MEMCPY_SG
Date: Thu,  3 Dec 2026 13:15:42 -0800
Message-ID: <20261203211542.2877574-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw8lMdRzFU54KtSy@SMW015318>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com> <20261201141259.2124188-9-daniel1.byrne@intel.com> <aw8lMdRzFU54KtSy@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 983141C000A
X-Stat-Signature: b9991g3nge4pzrf8abprt7jwerz9jrto
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam02
X-HE-Tag: 1796332925-888747
X-HE-Meta: U2FsdGVkX19TmJ1wYDDS1BfaLBXaufIA0Fl9AadH8tBXEbJzP+54Gd565eIxFUQ4Z7DQMvGUiSQRRrk+LB7vjXFT3hrcw/bv6el2lK59E9fPcK9F8HKseWE202DZaly+CAqQ9zFYDPztmOfSAl7nZjR+9JNI/yGwUhwg/pnC5GHSRVJHoMYcrjg75s+32gonlJDUK8OQMkldFfe9hSQAkXM5IsuMSXmlHquqx0ed9zLhmFKS7AWa35PWSpJoKljnCMB6Mm3uF+1/gwXFORYovAeaWX2tE+rLFUWgZsf+HQRGY+Sl21jX6OAjGQLOJIUIMk4b20oDGeCLyj6pgpGIR9J02+a+DLW/JKxbn5FBCG71n3Q6YdGmANmXVUkw0mcjZtXu6Ifr2PDKXwvmHKAiKfNnwahBFpAS+BiQzbelZ09L9WmAGK60rMvdxHtM6DmkrhAj5ghYCtGevXyaSv3xJqIG7iOBHrNGfmtzhA1OXHZezTjAe3jtorRncWEjF10/ZPWEJO82rRqb0BuEnp4bW7QY1rV71yXSRaezEGfU7SMWu9VJfXyxJKIz978v99PV0ZzL+KPh6X9t2n5itS+UySJ61bXq8Wq/8bGsZ6bt+TBSLDa2VJ32vib89sUWhaEmh47T4NhIghK4qtrqiX/E3HRnDYBiMgWxvMSAlrDVZWun5xKGjerm/mWfAMB0ExdRPBrx0IQI9xmZW+c4TloUafQEHuBJhRsJEnTcrV6SN03n39SlkZQJQq3Eq4A6ljKXGpmWiBa3N3t2TYJdOPb8KUK3iPJRqzK+7QoHr28lPfIIS6csPfXosfyG8mGfFvRTf135yOoRCzD9Efi3Dip+0IGdRQ3ET/ZSObQ0DRqRbQjNKm7rVwdIJJdGGqQEQQBNvqHknpPPl/XToU9/1NB9egMkWTfxQxn9FXwprnMHTNwj/B+QcO51k/m42ujuEKmabTRAL+BK/1ZW/YcdnCO
 tYBxX5oq
 /poj3aHoMbXR1oINjJ7cENxfq7mXrB7vEDqHUIMTL83ef0RXQmjP2ugo8aWgirvLAg4N0uaJTHBmSvyLEpIL9KSAtEQ8MsG3eUCVaCYmEHROEqJba1Z/cweuifAy4/yvsUAPan/BM0VrZcK+6IMJFIce0oJNBsLTDgZb9OfCKLl6N32+Qa8mOmP4gEYW/KsNcsLDMj8aPMlre5b59WmipRag9kRJ6bou/ABTRhmVP5LOp2TtPI8Wu/0ETcbie/2RQLKsggXBHuOEuhTwcEIwy6lCYFB6cer7wcgLWcUtV4JxK9+Vg1wNSFM+socvuu7L1JA91qx8jpZP3kvkno0fKWHJ6jjZIvDIZwdxZQgYGMYry0HA/z2RksLDCd7kTKy4W53qozncST8VrTW44kF4PyyIaRVgd+mhjv4MVwdg6PoQGOTIYCHIglazId+KYwa62/h5hOMQzKCAOQY295UFrRKbhxiLlk21nY6wkSg6ifw4Br8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(cc trimmed to the lists.)

On Tue, 1 Dec 2026 19:51:13 +0000, Frank Li wrote:
> The key is how resolve src_nents != dst_ndents case. and each sg is miss
> matched, for example:

Hi Frank,

Thanks for taking a look at this.

I kept the rule that provider.rst still has for this type:

  No matter what the overall size of the combined chunks for source and
  destination is, only as many bytes as the smallest of the two will be
  transmitted. That means the number and size of the scatter-gather
  buffers in both lists need not be the same, and that the operation
  functionally is equivalent to a strncpy where the count argument
  equals the smallest total size of the two scatter-gather list
  buffers.

So the transfer ends where the shorter of the two lists ends.

The way I handle a mismatch is that the provider walks both lists
together. Each piece is as long as what is left of the current source
entry or of the current destination entry, whichever is smaller, and
then the entry that ran out moves on to the next one. That gives at
most src_nents + dst_nents - 1 pieces, so 7 for the 3 and 5 entries in
your example. If a provider cannot do the whole transfer, it returns
NULL from the prep call and the client falls back to the CPU.

Since there isn't a provider in this series, the patch doesn't show
this. I have an idxd implementation that builds one DSA batch
descriptor with one copy per piece. It is not posted yet because it
depends on idxd fixes that are not all posted, but I would be happy to
share it. This is the general idea:

	dst_avail = sg_dma_len(dst_sg);
	src_avail = sg_dma_len(src_sg);

	for (i = 0; i < batch_max; i++) {
		dma_dst = sg_dma_address(dst_sg) + sg_dma_len(dst_sg) -
			dst_avail;
		dma_src = sg_dma_address(src_sg) + sg_dma_len(src_sg) -
			src_avail;

		len = min_t(size_t, dst_avail, src_avail);

		/* one MEMMOVE element of the batch: dma_src, dma_dst, len */

		/* a list moves to its next entry when this one is used up */
		dst_nents -= fetch_sg_and_pos(&dst_sg, &dst_avail, len);
		src_nents -= fetch_sg_and_pos(&src_sg, &src_avail, len);

		/* Stop when either scatter list is consumed. */
		if (!dst_nents || !src_nents ||
		    !min_t(size_t, dst_avail, src_avail))
			break;
	}

I can send the whole patch as well if that helps. The client in patch
10 does not rely on mismatched lists either. Its two lists have one
entry per folio, with the same length on both sides.

Thanks,
Daniel

