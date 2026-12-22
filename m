Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3725606A685
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er3cJG/2
Received: by kanga.kvack.org (Postfix)
	id E7C556B05B3; Mon, 21 Dec 2026 23:22:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2D716B05B4; Mon, 21 Dec 2026 23:22:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D69DA6B05B5; Mon, 21 Dec 2026 23:22:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B3B846B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:22:45 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4AE93141817
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:43 +0000 (UTC)
X-FDA: 85570323006.11.03F3A42
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7ECBC14000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:41 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Er3cJG/2";
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797913361;
	b=D2itlKF5vlQuQVy8dSfNKspT33nEo6F+Y/Kn+8Xx9iPgOU3lgtr021i7dgRPBlI5oXvPKd
	jYN2g+WwB8Qkq50lPCWLoekKIZ4MCm3FXkAV1FhICL3oxsREKwQGb4L9JfnXTueX19aUar
	vHqkGqxuXXyNupWvPdpR2fRnKS4mJFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797913361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M1nKmQxgSyYzjxK56D5xoYY0AaAB8g5L980ObFLVgTw=;
	b=jVscwfvYtIz6mYa4IIMd5Jnc0cNtgDFro7ed7YeAKHQ+sCQucTWdndnEL42Xxc80VeNB1K
	F9qmWj//+k/j7KZ1s9B1CgyZbRMzSMLj+V+vanzbvg3q1FdqB99DRUxqUtlkVnlWSR5V+a
	B92jiZ2E0yqnqyXwJ0HWCYYnEo1nq8w=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Er3cJG/2";
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8447447C8;
	Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802041F000DA;
	Tue, 22 Dec 2026 04:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913360;
	bh=M1nKmQxgSyYzjxK56D5xoYY0AaAB8g5L980ObFLVgTw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Er3cJG/25zmjV7tHWuoEGpUXrAFpOZKbSe1R2E0jy7Ju53BiVrXSHFv5nzSDrTbtV
	 mMoNNka+EH00nSk8IPAu5a06alS+G9KU8ezUg+Mle5ia07dxq2beRnws+yrTfwR+Rx
	 q58dLHzEUPlDBgC2++sbrin4FZISePY1pW6FPwCLV1jkjJ709QAOEKDcKw1kVk0V61
	 jcwPbvSmiW1gs6XPGH61DPKCIqJb/RyVkpTFHrM3K6PpW5EypmYPRZVgKFTYUQ92a8
	 j6hOk6vFVa735QMLwN4N/o8hPRDHWcypOHduwFLONEIu5N/R2cXbSC5H7FMgLA3p28
	 Av7SFd5qLBwiA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 02/27] vfio: Export various helpers from VFIO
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
In-Reply-To: <20261102153656.1431701-3-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-3-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334513.2593083.6833484114579500474.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=577; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Y+jXxlTDWvBONe3hOUCAHauI2pkIaLP20+Gi180gXaU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsH7nSffwUcpRU4X+vQTyu0NAxMr9Rd+69CA
 W+m2uacwUOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7BwAKCRC7dyhM23N6
 3qyMD/41y6IAPah208zMdUJ6Kq97MXLGKsHId3kp2FAOi/V/59Bi0gtwgJT442CcH41IeZpOwK5
 1CVXetfI4XXG5ycl8SxVtzu4Gcm5yMgmMCRROJ6bueRe0+n3wJpnt/0T3Bjg94G3zVoc7hu7GlM
 fL4XYzJ7GSlSmSw32/FgpbW+F7OnTG5HwS3IlXNWrSB+PnN6ukzWTDMzKSFOYJhiJulX7hqkzk/
 h4yYMm6snT0HFlmUDQ9vbWFhc2GU9xunFa7LQXk1K53Mp3aWoCb1dfu4dCLu67qx49NKotq36e+
 nqdNlt4h0wsKr9Dz2i7gPBKepiC0xKSGCODC+YlLnzptVFhGRbMDNGwJMFNJeqCCNrgCtJ2sNuO
 fmw4Qf5aP3JB0Tlubo8Wiv4FuqamaLPg4BUIK0FmFPNERnBZ0W9XdAgaNZbNu82KogH3K1eRsGQ
 mTHMmUWWza2vcegAPzO+Wh2SWRjUGQZW6cJZhgJinBAXJRcGPbcL1PeRoN47zJk59MI6gLXKhv7
 mHW3ZSEgqmwuF5++2gGjMt5PVqek4g31jJ4t1Y5JXBWhmXGJbaIJszdBh6Fl2gS/jcLpUk8K/yw
 QyAssP4jup5geaSTsrdxTYT55rfBjWQRI2COGp1wT57FBrMTBSQh8ogny1BjFsGcEYxG952KQf0
 I/LYvxDw/5LlKJg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7ECBC14000A
X-Stat-Signature: g98mykg9h1ofdwkdfxyt8c7oc5sm3p4g
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797913361-889644
X-HE-Meta: U2FsdGVkX19UnygqO/789Ve8zWVRqinmKoSwyaosQ75emuePHxzEaGcIry7zrCWhwVmSUsABGXDCSS9gvaiha8mOGJUNgjc+CB0CypyY9IFrU9XvUxFEXx1sOdPWZfERn4zSmHNgbypIeY6zWOdW+7WhtAo9U7lI1h+jNAyGaL3wLlDLJgXiu672t0fY9n8tkcHBZVyziz28B/iB+UcyWqf4MdwpmQHxxIMrkHOYEGPAddxI4E4mVwxufP4ue8D8QfqbESKIWDMStI1zG89hLqvaJwPHYpyrfakLN8UkMUpjfFxGlkvKDHhmqB638KBpuHWLoDUm8K1BhqWL/OSPw3iCleWoUvByz98SH1xppdN5FGhx2TUs5d6X90vOEhz+NadN518BpfBAuH+FY3fXokYJn9afwqM7a954azr9CxrKZbs+BeV67U4gcHP6PlGhjKlXozfw5GxsGQygywACML/eZdPpRju2F+z5mLWNrxyvtWX/KUHEW6ados22ykKY8IrjAK5xOSRGLL2xUtvng8stss7isVqtWjisuf+N0VeUXWS8broYAT3tszCswKgMBYbMWxLr0SjgQ7eQf1sGHpikaiYTpG6OVUodTVbLGRcIbcB6HksTgSjArxhnUH1Y0dokqpKJkZDYn5RY/jLqrdfV7q1PWs7BWStbB7JYkbP22J4CTVii6w+5VQ80h7Ha4NfMPHciN3ZLM5jofgaaW7dbl5Pdad3X08uc615eVnW9y35cesjSQOIlZH7VxfeMZpZFWVnoHlOpcpqzlsknXx1GSMrJBTtp0oAFbeYtuiBXrv1cnxLHZAWMwBETwAfujRT/CSN4o+N7xztTLhb7cp/bxUV7O6yY7CGXt7Gg0Gqcabq5PAjjzRJlOo/aFnvq09QNaMkUm2OIn0W7+zZzsEtX6jGSHZGk+p8ry/Dnl3pYFFCKhDPjbf0qYE40/gxaUVfo+QWT6nhiQGtASxS
 VR673xB8
 rwymCQXgJIrultoWjTidJDmemcLN7sjXoBZlr15iBFO858P7S/s8O96ciQjDrsUJiyZuIBX5wNFAe/8zfglYewS2qVD10uwovVJDWIiEE/uAtAZHAoSNp77sedkFyxubnYLc7r5buMFczKCm78EmkyCpalfDMimy+M5iSSWK7SVPol+JRYoJIm87tBoGU+FdM5lGY9hFGoJyba1qHz3Qk+an/CIG4j/oRQCbnLhFAVuEiyl/2rqP9n14Pp0Aj3ZsFSLmrlq24+418mGvcE7SRJZJyTV8pjQJM4K+AvWDAypvgmazx16d76eZNV5Qe2Xfi8YqNJgFsf4p1HnYVmr7E73myHuy/HvEJfWoDoLgL059wsDakyQY3Y8vRTYo+V+FNrtEtES58/9jh+Nqv4at/GuEZmdtqcfRJTakPEDpIjgyMIWHxMp1j/4Bs0HsAyRgJ83N03nog4TLcWI1Pa59Bs8a3PMEj4awOk+td9YcId2zFHDBmIzvcKpKwOQe1ZDVMegDI6qzS/HZoD/s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:31 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> The upcoming VFIO live update feature needs to access various helper
> functions for its logic which are not exported by default.
> 
> Export vfio_device_from_file() for other modules to use it, and make
> vfio_pci_ops non-static so it can be accessed within the vfio-pci
> module. Remove static from their declarations and add them in
> include/linux/vfio.h and drivers/vfio/pci/vfio_pci_priv.h header files.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


