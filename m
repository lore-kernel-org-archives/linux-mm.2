Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66011606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1KNumPy
Received: by kanga.kvack.org (Postfix)
	id 7E4B86B0965; Thu, 10 Dec 2026 15:41:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 795846B0967; Thu, 10 Dec 2026 15:41:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AAF96B0968; Thu, 10 Dec 2026 15:41:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 480D46B0965
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:41:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C0290120838
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:41:22 +0000 (UTC)
X-FDA: 85529243604.19.44F8B8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 24C3880007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:41:21 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d1KNumPy;
	spf=pass (imf30.hostedemail.com: domain of robh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796935281;
	b=7IhhxZoPNUxNhHIKwUkA0aeXdH3VjAaS8PDPhwHgbJiFSgiWXqMFuhWME3YNXNRQoAaLNG
	YoCO6Ef5CYR+rS0AHTmCnLSKo6MZUreHFHZE0M1deF4eANaz89npN4lFJKsZ5mhnrVslK0
	pmkbe7mquKokTkgCEBTve25T7kN0k/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796935281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hVY4iyqNrPhdW+V/kGJDBbHMzlbkZ0xKk8yw8qXsi5s=;
	b=DkyZuS0LjmATK/KqNqzhHRSafW0u5gThWxKRVAuGtFI9+UuOQM3draqS9ZQ8QNwus0M02k
	si7ZpHePtAWlR4fU5emYMHfQlsQTLAc/itPQaBGJ4tRlS14RMn3Rs7wHN3MPRJdcf5kGhv
	bLvwUCMF88J1fHz8dkt90IR0x8txl94=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d1KNumPy;
	spf=pass (imf30.hostedemail.com: domain of robh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CE7760CDF;
	Thu, 10 Dec 2026 20:41:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB0F1F0092B;
	Thu, 10 Dec 2026 20:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935280;
	bh=hVY4iyqNrPhdW+V/kGJDBbHMzlbkZ0xKk8yw8qXsi5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d1KNumPyGJIHGGTE0XxhjuWubhDuR8dCI4I8QIXISl3ujCbLscTLFVNZYBkbwIEBn
	 z+53uOJ0naQXXFKyO3NxmPtg87yJ7MDE8TLdanVhVOLSl8O9JJ8LZp9hmqpccXHUbc
	 N3cHNsDExtC35Zm5+gkF5XvCsJaioXdTeZTNeKmIueRHXv+VZxUvXKceD5VBp06wRM
	 oARP3GpAePMdT1avgbVEoJIeeVomVPMlDcHlROibsGdIDWuWyKYbJvW8+VwQQqrQiR
	 uS8VC8KaiSWG4Y0lnAw0yLNysGsNL31h4/lGaJVT8ecMm/w/A8hbgpdCye7iUAwGRf
	 iB0SxlMn5cr/A==
Date: Thu, 10 Dec 2026 14:41:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: linux-kernel@vger.kernel.org, chenhuacai@kernel.org, pjw@kernel.org,
	saravanak@kernel.org, will@kernel.org, devicetree@vger.kernel.org,
	dave.hansen@linux.intel.com, bp@alien8.de, pratyush@kernel.org,
	ruirui.yang@linux.dev, alex@ghiti.fr, kexec@lists.infradead.org,
	baoquan.he@linux.dev, x86@kernel.org, aou@eecs.berkeley.edu,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org, hpa@zytor.com,
	tglx@kernel.org, loongarch@lists.linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, iommu@lists.linux.dev, rppt@kernel.org,
	mark.rutland@arm.com, palmer@dabbelt.com, pasha.tatashin@soleen.com,
	m.szyprowski@samsung.com, mingo@redhat.com, catalin.marinas@arm.com,
	kernel@xen0n.name, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
Message-ID: <179693527817.1877894.12938326880078839236.robh@kernel.org>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 24C3880007
X-Rspamd-Server: rspam03
X-Stat-Signature: bbm3bmoywgm6wjhndxrpk16hp3e3mj4s
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796935281-270394
X-HE-Meta: U2FsdGVkX1+El2Dyu62wHLM0A+uvIVJzNFLsw7qFrNLB+A4dEJYttrwhwIbdy/3ccS+ZZhYBQKpwzh1BPn6ji7xmWfAbIHdCMcqlQObjgQ8C5oknCN6FczZI34iauym3F8Mnz7Hfh3RDUplIqHgTH+AbPA1aU4R9ZHFHd13w4eCq+mi8UxOZ3ZvO5b0gwNoYpiMlPtkeQlhglHRVy8zMoZy0eGBs7IMjfUvE4RV9LB16upgXeZerHwrTKzN8Xlv1XB2xDVaxdwKzJuzGZhgGvfHY83ubuYgAAm393TyxgZ70DF0BGhxp0aHGqXNrFThUxCKGcYqT02WlKydsalEZYaJuKO+TFoUNYIRxIk6onqGdmj9RGzg5UwVtfCJ87BRs/7lkkimBxkP223Tjxnz0gOUdrkBzbyZoZxHX0F1hGjgzJcAojw0kN1L9cmXEMKJAxh3wiX+1Sh+Ezde3YvoUXuWptYVR7SL/2QeHjfzLp9p/p8GA1FOFOhqMQx3oAbJ2BhBz3mKPeJx1j8LHMtYPZxdRxj0ww2HS31NLWzfEKvgIIAeAGEO1u0vKgkrEyINiVCqVNXezPVnkwVfCgVpupJCj7YMqQQiNNDDFzVdk7hHpL8K/jLt321f4WjIFwI1ltDIeOHDBtLvZfG5EEFqR5KT6E64oKOXOAKgQfMdiMSpuw9K1mIqIL1OSfV4T++w7JFachurxnutyaNqnepCK2AfHH+Wa9kp7vwNv63liEoHmyTyUQGpJjsajLEbKm9kIduItC1lF6ZJC8ygUUpI+oIQ0S/VY0XIH8F2C7u17iCw/5RILdbILVsEurRxhLBg7Q3BEPiWbwtf+fWhfOI1/GsQDRIhNBcisrWE1xeZOdaHvD2w8b3+zcNEPMEq0WpJCmgUU4dp8dQXShS9WNcuYwdpI8o8zl43wehCvPPH8gFuCUp6ZSKZ4+wT7iQq21QxoiWcHIHsSXdhQ311Mwjy
 B0S/GXuC
 KpoaLYRqL9VFEERnXu/pZ6UbzAPdCqunq/BfeBbdwlIxoWf/7fOGVh9EPwnLELKN9e4B858z3prXwxduvD4BQ5ysNLeXfmc6ny36F5kmYj4uJ2Q1oU0SNq4XBDxfp01mpw1ahkFHyZhh8j19Dt739uVrIc1YNFmKBmG+9ki6FeZ9hf0XQmYywaZfamS4x4aAxLKM+RcBtdqlAh+phkb6oTSRlJvnJHJVLFXpfaotpTw1yiLWvDyISGuEAcvIxHXRHM5f6wjj486FbTSMPwlvxo5vq6/DWOgn5CzCg2XGFXJDlS0GvMoJJy4aJYK3gjhJtueVeodHjeDfjMOOw7NwQzdJTHdCB7A49QUWrJE5Drr6Inm6z1icuXgDRbkVkF5agA8TpJO4A3rjlF9jTRiBYKYCpPvxdmpB/cHd4blVQ9nfP5i53skhulKICJQeBflbouTbRDRKp5ZyKuZz1FBV+ztCY/6IMXLyhcbsx/pV0QUghUc6AfSZX7H82SCxF01BctZgrdMAisTeUYgyG4uVF9hxkHfhPK5aMqPIDwwFtZlroRLXX94kdM0HHhtM7/U+C66RdEe6XQdT5P776xWaRSVz3yH3agvDT3Zj9QP1/LduE0quGTpNYsLxGgqeXVSgzWPfuYwPyOK6o97zv49ngQGcKTJdpAUJSB7mz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 10:49:31 +0800, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.
> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


