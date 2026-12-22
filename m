Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE0CD606A68B
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjrj1rNt
Received: by kanga.kvack.org (Postfix)
	id 94D4F6B05B5; Mon, 21 Dec 2026 23:22:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9244B6B05B6; Mon, 21 Dec 2026 23:22:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 860D86B05B7; Mon, 21 Dec 2026 23:22:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 678626B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:22:50 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C780C1A01BE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:49 +0000 (UTC)
X-FDA: 85570323258.19.9BA316A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 129CC8000C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yjrj1rNt;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797913368;
	b=wtlfiXdyp3SrkbjfQz7dmWINWLoLV+5gUmGV4fe0oKwOYPIVJi3c8U0kVpY1fKfqfEqg4i
	tOcukIQgYQsBfjD5aZAPuyqJPZM8QNcPj23lhvreaNb4uC4GEqgAvcjYU1chwg/TPeoAGT
	lChZiVU3OniIragso6OSLNhgABNguY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797913368;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DbuuOoS6LrRKTc40LJYNmsnvfGn+86ERrXwoAby9VOo=;
	b=IVfKx/vQDUGay2O4EbSxRf2/InIN32vSnNVZ/gd07aLauyTwPz6SArcq1x3Hjy5I41hhyS
	agIha3jLQ0OwiYfh+TtpumE/zc4pKOn5oMv1B0kRYDKK1UGowrEzqv2YmZh7YydbyXOIIb
	oiT0MQApEVf+6liVMM3wJ0I/GOPO6YY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yjrj1rNt;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93B1261177;
	Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D95E1F000DA;
	Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913367;
	bh=DbuuOoS6LrRKTc40LJYNmsnvfGn+86ERrXwoAby9VOo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Yjrj1rNt6eU4Ou8PuIJYakbmIsMnba0PfolZg+9W4hk4oZ15go2lOycaiWLGI8cdG
	 Xm2CKY7beCYF3zYphLEVk4yzTDyE6FOE+Ko616nGKtR9Vxj6MSSxnpEWEosg0qnym3
	 mhTOmspoboMzUlAy/Tt930nsTyyuIehutdKse7qeuLS/Ob5XF3S6L7Qu3/UdqvIKn3
	 0lzweJeAfYoeylAdNRrNprGlX1Ss2y8Z9tiEMe0Hp8WX43EwfDPyE8x76EJDZqP/PZ
	 E0BkOYR0+isMnmny8TiOrqKink7w/0cEToQWsAMPm85Fr+lOn0fIAy13ZRHv/erCrJ
	 V99+u7osvmtCw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 04/27] vfio/pci: Register a file handler with Live
 Update Orchestrator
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
In-Reply-To: <20261102153656.1431701-5-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-5-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334515.2593083.15374896852186317914.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=568; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=2ATXtzZjv7Foc9D3a56W2DNA/xEpdtraDntsNanptlg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsI6pqH7FQ2PchTUewBhx0ykMlrb8EvQJSdL
 EPquV3FpqqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CAAKCRC7dyhM23N6
 3vs8D/9b2C4mQIlm7f+svzjmNZuBdw0O0to2AlegvHgZp59MzrmLqCPbTNAXNec6KNyrO7PuFGm
 KAN9zpQ15h1c90nX6DhBahU6WDxoOzrjVBMSZOq+ar+3XnhoYZ8kgQ2fT1XYHyWdzb8EVX6nkLj
 64pNZP0OWT/7XVZdQTnX28tlhiZGVNWyN1MNrfK0HHj1KqTJaZJ/D1+cNuEouP+tcZQYU1hZqsL
 DsOK5Bbk/FSJPLSqizv6QH7CVfm/Wyjs0EqBr9myMpLiRs+dHkGuwVSiZOV0UVQOxpV8Jcm6r7O
 dNmESmYRAROVKaL9/BL8UFHMFvdsZ8mStg/tko1gkpfdohfgqZbHB5MN4QWHHiFBJu+JihFhBwJ
 8ClpRf6ZjMVyaKYuK/r6qeqowseIwpW22TGHgJul1QnpzqipmrTOlwsbQJBS4C0e+xdzbB0XWsS
 i/wyWTGCQpfbq8z4c4KCaRHcEP4MV+bO4zlQ4HaREzSZtH0SLFIGlpIIw4dgGBvJu8ICgKW2lBf
 9W739fowvbNh8kGx3u7shK6WWaMgh4PT1NLqA3a0kLo2TjPKEz2NDb9dkT8z78xhYHGxNZqJS3n
 kLnTtrK6RLHTYM8EcAh3clkZjMDqto9cW72ho16Tub0Qms0I8H3BSgwK1zpZwD+iUkHriVhCobX
 ZDslYLbU3e5iSBQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 129CC8000C
X-Rspam-User:
X-Stat-Signature: ezoygpatme34i7ouogtwccdntxa8qw7e
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797913367-797750
X-HE-Meta: U2FsdGVkX19I+qMBz9nE99BRDs8Iiqt9UuY6kgBW1RcauvtKnKckmNogsCDcP7wax9Eji8mcZ6QL7VDeBb0WIpzsRI4/uFhfIeqCgstTQOCNvy3cw6u06BOWuuo+y76tC6E4OV15B/3dsxv/6QTp0xwIcDRBx2L3v7sUNxNbIfrF0EsUgU4K4Ewi4VmEevz9FjQYim8PYyCPRs6N34jJq/tnvq914DBFsqfYLVJ60sutgn/ddpOydo7OI7IFZHAQv/xluu01e3Dqy8ZMsg5OJAb/MEJYbKacHeSdKAGHnfyicpOkFZsjwakupzB63DtHfxnBfvH67xA0/fedYG47BiP5qC0VOiqPAnQ/gdUVr17/9PTB7ZpXf9q6W3V96LEjh2kswecLvSSzV7wJ0xWcbMLhyA3iFRGDNrsU67CoZ0QLkPo3R9Kc1nuBpDC26LIgCaRZv8DN5LY0Nw5rR3v6nMh3HPv3BK2daBT/utQYZ0/UXrKZf7sAcz1Bxz6emG6yxlJ+U6635M+reZZBtkUSHtTjctSIrJHkhQpzlSWJDGqXPeKZ8wLRgCOTgEijvD1JT06ZlgvIfM6Hd9LjgL2j5rmDGJF8GwCQsf2rjJgJ5+k/apxIW+t5/rB5ZyTTrriOCWDy5sVChEI8RlzQLdWjQy4IqwJXSh1a7ZTJGvvGyNKZLu5uYEXyj6nQix7a04H0woN9T4BkL9e9jyv1sUwSbp1Kw0DvOqF/qa53HsGctR+DuHxmQwjOzT2ink6vQUiSUKsZE5zGBxBLV5KbbUsQe1JLqaGyiCehUZ4eOGhWUMiVlFWZ93pmxOn8/11QcbL6eUNT1cjtGXrLfG9MOCtlhK+p5wRi4iKuEx5MM12cydfbt9txpZFDOfha3u6oMYZtvcgkBnD3UMr6OzhNJ8DVJLwxNdknbFeHe4V+MDb2lrtntlXL1/gcvQRi4mqYEDfBnL66fhulP82s+wdX5gi
 wPsfFXWj
 bbW+dH8XqWJjlILdrR6xZYsVp5Nfb5RdKzuBrTTfDsQ1v3AxlR+otFEQPa7cIumrnHNL9PxLnqVaeU8e3Jc2rB6dBpih1C9aoZlRYJE4gGXtSVbitWq8Kl6YokoLJOlnzIzNopySvieSet5ZU3d1ppKKE7X8DmQl+dkbycCs9y9rm7Ww/wfTArdGWZ6ZSCks5fub9w5d0b4WP4YjOw7g2yk3q6dhIENT4jXKnnIZfe7ld+jcHZxI5EquzyI2iIrcaKH0Nxp/W8ODZpqdzPWn+3GfoTXwYmdFH33IaV3z6idU76YYuYlgbWYPQoKnqrAClfBSgOkshaMghQkqTaoqLGFzxInk2jXrn57hREpS2RtQyuZJb7lgnn559a98/oUWAld2ls3QjfER1HAsi/43+Qs3AkelhE447+kH8clfzGNKYumiLcjN/hDPSdUI2U6YFSB+eXrB8Dh37ceEc+iM+4FyBCGkWTGoPchuevkKOHG0kWgY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:33 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Register a live update file handler for vfio-pci device files. Add stub
> implementations of all required callbacks so that registration does not
> fail. Register it with both live update framework and PCI subsystem.
> 
> This file handler will be extended in subsequent commits to enable a
> device bound to vfio-pci to run without interruption while the host is
> going through a kexec Live Update.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


