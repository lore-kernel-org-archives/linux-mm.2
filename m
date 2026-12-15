Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54112606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=DUg7z7Lx
Received: by kanga.kvack.org (Postfix)
	id 657156B00EF; Tue, 15 Dec 2026 01:14:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 608A26B05B1; Tue, 15 Dec 2026 01:14:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D00A6B05B2; Tue, 15 Dec 2026 01:14:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1944E6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:14:47 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8507F40EC6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:14:46 +0000 (UTC)
X-FDA: 85545203772.07.85B84AC
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6ECA3A0003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:14:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=DUg7z7Lx;
	spf=pass (imf15.hostedemail.com: domain of saravanand@crusoe.ai designates 209.85.210.178 as permitted sender) smtp.mailfrom=saravanand@crusoe.ai;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797315284;
	b=SPtejpVrq2+YTNUyj054Hrj90jrVyP1WXX6l2rAmhyt9HWOV54BTVWKlnRkEZAkeEak3fT
	r1p9gOUGP/g5VQn4KVjA4nf5sGJeEyA60WHLROeYXHFMzeegjf9ilhNNh4KB9OQtQumiS6
	jzWmYHpXb9b2YF49Y97pf88GORGN5oA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797315284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
	b=Cks6KNJz1semoI6Cg3GtppdpS1wWprTHbp9VGl4TCG/Flf6rNwLfxZKuSQEwqZFaqUsqLD
	VOxnIM9VYBDYPFcdatzliEkvz9377jDc5KgFzdRyGvKjdWRQeBhf+mi1/sIO5aPF5u9t8T
	IbXnQKbFht6I21v1P2RhRL/Lu3LMrPQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=DUg7z7Lx;
	spf=pass (imf15.hostedemail.com: domain of saravanand@crusoe.ai designates 209.85.210.178 as permitted sender) smtp.mailfrom=saravanand@crusoe.ai;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so264556b3a.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1797315283; x=1797920083; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=DUg7z7Lx3TqLued5q6v9syELQzAVoIMcOnWHaK91Pnkc6YTnmSf/hg+HUNyr4Zg9Dd
         zu/ynkC1/WOad6iXVjPXvB6Ug9uRaLAqRIohaHLdTNFkEjfTwIbI7fxsuPwiuU6I24Z5
         b9qZrYmWliC+17UQ2Yx5ODGrE2H9doHTB/u1tvKzGvwoWD7qu2cv4a7vH9MHjN20en/R
         fey9FZCjq15HwLxJC471iUSZJmEKHC/wNOo2HDZCWJs2vzGGM/wCRDORm9nR62A57paS
         WAW9alzb0f5c8mEwd2X7Ot9NyHmCeITBdnavmgnhViOuzXTAZokJmin0KgiI1SgEyga2
         X9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315283; x=1797920083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=FOceFHgvY0JRRDN/iMr6rWYMyFGBsZfyfjgyCFJziHQvtdW+GFgjeho9GTClfNdJoj
         FUT1m/wm/Cw73xaZqFW5TUx6fkIpFAt88QZrLWXr2auf+GMQ+kBRJMS5gmmbQYnzZSZY
         ndcbP0J5DNTgeV/BVwouB7DXTR7uRkggmFj/towt8xt1nsP9VP1FiHX7yRhPUDqynz/O
         31CGcgnF1F4GT//nrSHcbINFOX4QYgBfYzmPGRnAqULBnmOOxq1/6GBv6MbZnKcSNspF
         tdPhcPZnFvKQ0zghmldtdjCdOrS2YxNlyR4X7qRktYi/dUXLPFxvtGy9DZsjMIzrLyWN
         1myA==
X-Forwarded-Encrypted: i=1; AL+hErEBLWqunqIpeEk29ncEuM+9xyM5j+IiZVEGDUBJz8VgKrBkBWHdl3jfYQ9sqWu0b97U+VhoZNmZXw==@kvack.org
X-Gm-Message-State: AB4q+uETZ6m9I+CG8bch2SVAawOyk05N3hDolmk4qHJJx7j7mEE1fBKX
	gR1HGlaUsFPnBElyUROxpu3A76EI+t0aOa8NmnMYN6HOYDsfMAT5cZrpZ+nZdXdD8KM=
X-Gm-Gg: AZFdTZcJHsbwXF/z6QsW9UClWx5TwzWfiW8w0eHjMsskmBavkKjZ+VRaVU1IeYIjMDT
	GMZIRQyzPp8KWKuNfWBBnxrkm6a8c5kQu7QzzDUiP+gc2r70nQ++9ncwsm1NpenK/fk4YkgIWYG
	grjfnKobf2FiEwUTPyk0V2HcZLU19wX0LFPwDjucr2I7SWkXgdRBFBOkblTH4S+uaAYwQe30jHx
	9COa1yDhxq/Y0JH+r27RtcxNNIKyT7tcAFvw3b6iiw2s78YG3Mg6dfSGo/7FBI5TECUj6vAvLnK
	DS2gjjoN8VSip8F7CwWDa6jcyBSt1pv0lkJy+owfk/ZU7czfaz2ILpjYE87cC5uL80sdbIcz0LV
	5P/HKCq5H69kA05oEK6sI2igG/R6okKB8nVk9amHcghYgD1ag7stEohsYGSzOtGTH0B6IdN7FZl
	tr3mlsncJclA4m08RkMPRzJ06beTFH+p86rhKVyiGN2dc5crpMAhfseMloGDVrWHYzjsJLO2VKK
	rXSW+ji2h5JC4nbHvpFguczqVJhsbqlY7oW0Htc+TeBSa7Ds65J0QvHTjItj0wQ58nMpghCIdf5
	NtYmUy2xmUV0QCEzhjujS5fwwzvnO8z2arTQy6l+ZXjEOtbYN3T9oI//ZDOSJPF5w1L89y9eq4V
	96EqlwknuzRcdnTyJIjLQsPlJjMg=
X-Received: by 2002:a05:6a00:182a:b0:8e0:91dc:9944 with SMTP id d2e1a72fcca58-8e9ea5d81bcmr6524119b3a.25.1797315282996;
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([2405:201:e012:b159:a1:2265:a312:b8e3])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm827891b3a.17.2026.12.14.22.14.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	liveupdate@lists.linux.dev,
	Ackerley Tng <ackerleytng@google.com>,
	Alexander Graf <graf@amazon.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Chris Down <chris@chrisdown.name>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	James Gowans <jgowans@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Maximillian Heyne <mheyne@amazon.de>,
	Mike Rapoport <rppt@kernel.org>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Praveen Kumar <kpraveen.lkml@gmail.com>,
	Sagi Shahar <sagis@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Tycho Andersen <Tycho.Andersen@amd.com>,
	Vipin Sharma <vipinsh@google.com>,
	Vishal Annapurve <vannapurve@google.com>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Kevin Tian <kevin.tian@intel.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Paul Turner <pjt@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chao Gao <chao.gao@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	James Morse <james.morse@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Will Deacon <will@kernel.org>
Subject: Re: [RFC v2] OrphanVM: The Caretaker approach for Live Update
Date: Mon, 14 Dec 2026 22:14:11 -0800
Message-ID: <20261215061416.27322-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207040844.3940737-1-tatashin@kernel.org>
References: <20261207040844.3940737-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6ECA3A0003
X-Rspam-User:
X-Stat-Signature: 9bmfxcoyurnt6dbci345ch9q1wucpjt9
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797315284-376913
X-HE-Meta: U2FsdGVkX1/Um1MVtA+7lxpjy5iRCbGnRwECAnxYXq2Avd/zXfMYXYpIu/cxn2o6TB6gXlA6z1i5wKwz+tD0tz3qRJos3/KIIHwJ/l0Mk16ERNVoihPz6+e5dvgvNhO03mbvnE5YBFBTwOrwE+ZQlReKPKKFozri0u7Vxlw1Yhv5NjKZzud8Q3yhv3WEU4BP0dwuSDF1eDDonfm/AbvjPUp7D24ffJc7nNLUtzfv3XeIsa7YLGMi1/6sy7kZla7RU6YAUSpwHuUKiKNlU+cbtl82WwimPzOvKsDWyK+wmSXb4AT8fscuFFvNHaQpnQPOkL7fEYRguJzr8ggUo3WQk86i0i3DLxnk7TM/a7qgSosFpndz9RGP6KQ63GQnVGt22wqduOaemp5ux2E66uw7oSR4/13s+0qZW1CyNV1o2sPisdrAee7d9Yjk94yhEzJcyY/O2hSxZnQGWMGs9YdRG1B4ExNv9AhT2KJGDhjaAuaJ8SWHSB+WiuGEWeQk3a58LPt4Via0kjuC/YKPp/o69okvubBpyVOW353SYXX1UmEPATzsd2wJQlBaQ4+U9yehETULfwvAyX2WGJrPLVyesC/nGgeUmdBRO18eDPvDBV101REB39XIZohoSB1zJmJl/vYR6PCOnNCKgh0f+SRe0ZOjTpA6bKzyvYPWxuoNFxvcZLeTiIJ00uwM1MrAjTiWS1mZNOXfQmdLpVunMfz1WWvsKpaqZIbcqpLENMi3a3hNqjBfkQ6rHwy26weY7JIGBqcbbmy7+IuCJruMsq5L++TnHkSU2bjq9Jbck32xFB7D5nUl0++6FQsavrNJJFnBJrTjcZ09dW1/dgqAfJfuWrL1V0nIY9F5ajsv3vByC1rE9vRSGKb0groyIQEuyi3XazhhYJH3LV+x4qZSFwYdVLp03uEKWDWZCuUqQQruf7IOFojavFreK2cfWLT4+ci3suqkyO23Io2N+tEim8A
 XtpQi7V/
 fei/67iiVUY6zQq3tXaeJxtjlAzYZ6eRrMgBPTpshTONEnWPIKNxEbawLCfZVPNUTg8LmOVtEc5U4wldWbMjTZEyw+U+PYIpDpyYPdu1DvNCbwYG3kuUlOUW0Ea1ZGQISA4E4dovzYCYfSdm+yMa+sm+VeKjc3NvldWRLHu+h5kGKRmhLaU2Mh1mcsNxrMMIzjXZwtUVCQ2BfJVYA0sfmNSpxRii0HflqAn2rnqAW385wXHyki/U5bC9s6Fxm5648rYk61xNcr27HkUTQiGD3Hc1jbxDmgxf5cBW4ov8g9kwypLWmhv/B/9vflhsYlGZqCr52bbYJtK9TPOfH4RtCgpvUaqBtmZIyV5H9Xnzr11FzTnReveOdKYl/4OsrVA01zcFs4bKAttTGGttadqniY5sxwAo0LrXrMmybp/LBsPFhLYKcJ9EbKDxkGy4Aj4pV72woskejjGzcaYV8/Z4DfSAW9EHyIJfJLjono2F0qlvUiQWixQV+u/VaXalnVVawRKBTXSTgLcG82vT7DZupdYNrKyYJvXXmbBHn7VJeiqLdy5n6Hq29MSeww+g8JeKJt47lP7DshSgrr2w7o0OnC6aB9lIlcDjuTRfj+byNjShxN1neMtvI2c75vpZ3IH+r8yLqIzs6x4OXuoint8RNI3v6p9mluG7e3Xqo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks for writing this up. I raised this on Dec 14,2026 Hypervisor Live
Update call and I am following up here so the questions are on the list
with the relevant parts of the RFC next to it.

On Sun, Dec 06, 2026 at 11:08:43PM -0500, Pasha Tatashin wrote:
> Management Gap: the interval in which the host has no functioning
> control plane: from MO1 starting kexec until MO2 is ready to take the
> VMs back. With LC1..LCn, the VMs keep running through it.

[...]

> The invariant keeps the rest of the design simple. Device, IOMMU and
> interrupt-remapping state have exactly one owner chain, MO1 -> KHO ->
> MO2, and LC is not on it.

[...]

> LC services the data plane. It cannot perform control-plane hardware
> accesses: PCI config-space writes, FLR or reset, MSI-X vector
> reconfiguration, host-backed storage or network I/O, and host-managed
> guest memory allocation (page faults on unpopulated or overcommitted
> memory).

The three cases that follow this paragraph are all requests that the
guest or the VMM starts, and each one is either deferred, absorbed by a
guest retry or blocks a vCPU until MO2 is back.

I could not find the case where the device itself asks the host for
service while the guest runs. An SR-IOV virtual function is the example
I have in mind, and mlx5 is where we have seen it.

We pass ConnectX-7 InfiniBand VFs to guests with vfio-pci. The RDMA data
path of such a VF needs nothing from the host, which fits the LC model
well. The RDMA control path is different. When a guest creates a queue
pair or a completion queue, or registers a memory region, the guest's
mlx5 driver sends CREATE_QP, CREATE_CQ or CREATE_MKEY on the VF's own
command queue. The VMM does not trap any of this. Because the on-chip
SRAM is very small, the firmware then needs somewhere to store the new
context, and it stores it in host memory. When the pages it already
holds run low, it raises a PAGE_REQUEST event on the PF's event queue
that names the VF's function id and a page count. The PF driver in the
host answers by allocating those pages from host memory and giving them
to the firmware.

This is the steady path for a running guest and not something that only
happens when the VF is enabled. We have traced it from guest verbs down
to the host page allocations, and on our hosts the firmware pages held
for VFs grow with the RDMA objects the guests create. A large memory
registration alone can ask for many thousands of pages.

During the Management Gap the PF has no driver. MO1 has started kexec
and MO2 has not probed the PF yet, and the LC cannot stand in because
it has no PCI subsystem and is not on the owner chain. So a guest that
registers memory or opens a connection in that window causes a page
request that nobody answers. The mechanisms in Section 4.5 do not seem
to apply either, because the request never passes through the VMM. It
goes from the guest driver to the firmware and from the firmware to
the PF.

> MO1 keeps only its housekeeping CPU(s) and executes kexec into MO2 while
> LC1..LCn keep running their VMs. MO2 boots as it would boot normally
> during live update, skips preserved pCPUs in smp_init(), initializes
> host devices, and adopts the preserved PCI/VFIO/IOMMU/IRTE state without
> resetting active pass-through devices. The duration of this phase does
> not affect guest execution; it only bounds how long the control-plane
> limits of Section 4.5 apply.

For a VF this is where I am unsure. The guest's mlx5 driver is waiting
on a firmware command that cannot complete until the PF driver gives
pages, so the length of the gap does reach the guest, through the
command timeout in the guest driver. I do not know what the firmware
does with a page request that stays unanswered, and that may be a
question for the mlx5 maintainers.

1. Is a device initiated request to a host PF driver meant to be a
   fourth case in Section 4.5? If so, is the expectation that the
   device holds the request and MO2's PF driver picks it up after it
   adopts the PF ?

2. Does the design expect the PF driver to prepare before MO1 starts
   kexec, for example by giving the firmware enough pages for its VFs
   ahead of time, and would that be a new step for PF drivers in the
   freeze path ?

3. Is there a bound on the Management Gap that a PF driver or a guest
   VF driver can rely on?

4. Or is the expectation that an RDMA guest gets the PF itself, so the
   guest's own driver gives the firmware its pages and nothing is
   needed from a host driver during the gap ? That would take the PF
   away from the host, and we use the PF today to limit the firmware
   pages each VF can consume.

>  | T3.7 | VFIO live-device preservation and BAR dma-buf preservation     |
>  |      |   Keep bus mastering and DMA active without reset at freeze;   |
>  |      |   preserve PCI config state, resizable BARs, SR-IOV PF/VF and  |
>  |      |   iommufd domains (ATS, PASID); VFIO BAR dma-buf handler for   |
>  |      |   P2P and LC exposure                                          |

I read this, and item 5 of David's PCI roadmap [1], as preserving the
PF's SR-IOV configuration from MO1 to MO2 so the VFs are not torn down.
The November 30 notes [2] also mention NVIDIA looking at live update in
mlx5_core. All of that is about carrying state across the kexec. My
question is about the time in between, which a plain live update does
not have to think about because the guest is paused for it.

For us this decides whether the caretaker can run RDMA guests through
the gap or whether those VMs have to stay paused.

Thanks,
Saravanan D.

[1] https://lore.kernel.org/all/20261001232133.560284-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261211040528.193294-1-tatashin@kernel.org/

