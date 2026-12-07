Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1BCA606A68A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EX3hUdE8
Received: by kanga.kvack.org (Postfix)
	id 249206B00EF; Mon,  7 Dec 2026 13:41:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 220656B05B1; Mon,  7 Dec 2026 13:41:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 136C86B05B8; Mon,  7 Dec 2026 13:41:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2BB36B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:41:42 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7C46580A5D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:41:42 +0000 (UTC)
X-FDA: 85518055644.13.498EBBF
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9F27AC0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:41:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EX3hUdE8;
	spf=pass (imf22.hostedemail.com: domain of dmatlack@google.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796668900;
	b=1yH/jtFZgRnUU2OTuV18ZQrW4LFBVAjXVqcogABpWANoRDdLW9YlxjGuKdthlayuQNVpt6
	1SxNhpXrCwuciPSjJwY9VSYlWxkxGDXpRvzCvTbHogoyanJ+HBqGUgBVTNvmxXlOKlvGc/
	R6ju8o1BSvbAtf+/ZgjKxH1/dM2JH0A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
	b=S5O9FdtMOJ4r2IaSVkhyqWt45VZX/HRONbl3h/RanIL4KvX/Q3Myhya94c7XcA9FJRkN83
	4fPtUH2GhsilsicQpQJZrj1XRnGcvPbIPxywqMiiJdLSVDhpH+1zrAv1fNLVS0bzm5o8IV
	Wu+c1njwAaALe3yAKFZWbBmlPwgimdQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EX3hUdE8;
	spf=pass (imf22.hostedemail.com: domain of dmatlack@google.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1677481b3a.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668899; x=1797273699; darn=kvack.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=EX3hUdE8Tm6SHd4QbI5ESM/cyqQMSDEHn7I6cHq0BjuIDP40PvyvXv+J+IZbaF/dlN
         ZI6bEz2H2LtjDeRwXHsHaU7mu0M+n21QoqPAnaWdTL2nCoUqsba/u7So4eOWnW08ivEB
         zyrhx1IZrT8ipt6NhX5aoqtvZqRNNtI9YWMaLYQLg8eo5Vh1Sooi6VkDa2u7WdXmyaVf
         XdDptue2+eVTgBJVLf4M39Z61ZqfFO6rD5NSoDjRh0hdlJEfAe9HEICvZDybBX2+zHEP
         +g8nZycA/WCbNHmXq4EDofCAK2jyRhxlkU6pfKIVAZLeSHcUMZBN3gER64bIQiDRbk+/
         VBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668899; x=1797273699;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=2JdDR65P3ifCbc/U550i3l/CKY6xprIWOnc8nmSQiS1zYSUjWIjzE5nuD84fr7IksO
         v8wLHQfdh3xQhdKW3Cdpx+DTNliJT2/G3wy39x4kx2FizJILOW4CPHce/Zyu9rKT+P/E
         a1KcdP3rgOsHu03aVgJxj4FkQf6eHWAUonu0lP+2fEkWcqtOyjpvT6dQ7iMEs6591uWO
         dCRvqej1019fqYiZfAQJ5tTkPp5Pm2sXGhI5x4nNdOsqCTgnQutQCNuNWUsyfdvPViqj
         9qtyEMuFgiX/3n5p70t+4LB9S29WWcsAKNZEu+RagpIYPgnUvgm6TFAdOBR2vo3K948v
         DS/g==
X-Forwarded-Encrypted: i=1; AL+hErHpWTIo6aRQHohethmqdrjKbKoJ+3aMBEbuDDoy/8CBoGjxPOfHwqTj4eBRCUG8avmckryRtkuSMg==@kvack.org
X-Gm-Message-State: AB4q+uFMexB4i1Z+nOGRyU7W9Z4QfKo9pTKUTSyLtersjPpa4/FQ577O
	pvcxxqp0kj8XmcqNksnEBJv97Vj0kd4/N4SudrOF4KL3LkN/18d2D+9GTRMXh3I0PA==
X-Gm-Gg: AZFdTZePU0t1ZQEdDa2ACArXCpfUqJKJlsch7RLggt5eABA2RgWbejPaVKw3OQ+qFYO
	9aXPl91S8LHTkYHSgLt5CsDScB2bYrN2fozbJf/2p0cKmmFYHdn6hOLt2mY98brn4eDq2ZIyoxR
	grUIk+q77JCUN9VcPohhgCtLddAlHf0snkmGJYlqK5ko6Kwex9iSWk1PFvZY//RUwZkGz3FNHq0
	Ra1b8Yb1Fw80BZIikcC9rst2qq+J8GRDma83TTe9dpQleLVJt8NIvkqOD2phQxb6Zwa1TLAxVzC
	v+wfzZNFV96i2si5iChQzOtNUNK9VKzZ41JH1Y6xzG2/PngFGqu0E7ISJjCMJT0cnKDh1XO5jwX
	aW3r691crJDzhvzNYPal7kjLV4E1ay01QK3JxC1zt3hVTugOsxlE9oQPXhhaTA2OmKZ208ds7KU
	Vceom00XI9oEhKHRe8xc16d4vi3oIf5/O42n7n7E9mDtryzMn2FjehDuLkTnhb8R6n89yC1lgy6
	zJCIjF0Cy+FXtpDSWz+r6W8ek0dA+KoJRFqJonumIVguFOadVqeuKaxCw49rk3TFTa6ssMlwri+
	fGfjPf7sZWpQnjOEpMTQAdPcTIoREEsb7rh7vug2iGsEf9wTGjr8YfQFby/dXJD+
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr10289026a91.47.1796668898533;
        Mon, 07 Dec 2026 10:41:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm406715a91.14.2026.12.07.10.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:41:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:41:35 -0800
Message-Id: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com> <axPPWzneNOTaBbiA@wunner.de>
In-Reply-To: <axPPWzneNOTaBbiA@wunner.de>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9F27AC0008
X-Rspam-User:
X-Stat-Signature: domuddcrm4j6ehgcz3n6kyi5gndxc6uk
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796668900-25253
X-HE-Meta: U2FsdGVkX1/FmsWwh0vhSHuiBJqTsgwxMLl8/ioAh4OoBoEkAel302QwXm2KKeKm5TaAmtPmMnAQKMhs1YD0W4MWYWd/Xjmqn83lezM3l+IwOVL4N0z6hfe7s9555xOTdBlyiYJhACog4VKZHz6T0pcbuF/+RnO7BTFVTFZrCF1Ubme6ThZsaY35PMhTs+dQvikoKO1jsAMy1pgBWC4Gi1M/Juii+4PMRR5AycfVvaXG0IJkeqlA54QIEcbO7tWSzTTg6jf64mWzBhuxQm5gf3yE2VZjR8FkAxG01dcllOO3DR90/gdcvCP2wpzZpjsi1cIiZQGohgSBzwUD288zw8Z92lJrgJrZrDQ6Xocfk1E5bMZe+VpSDTk4eD0WUy3T6vtpq5UPEgvg1v+cE3d0wsnB1ser3sBja7kzlE6g37IvMnCPBIALRUBVxOlcv+YtuoKzix6OWzDFDZuc+M6gtYs8WPS+Oa2NUdf3lh9203MSDtALhwq1yGdy2sgXKvCAMnYM9uKstVYfDsI7dcwc8c51viIhYVTIXoxcVKT8l/pic/vCMlnAdUCAJAGG2jG1Z21XYQVDOnK/Yh4NXZttFUzZRWNZ6LrJToUBsVIp9Tql30hI7rUhbvkctFe1ky3SGLfEOeo/sPQNMmiVzvlHgnYPKg+JWqymYWl10QVAkaSbSKZjJ0o78dweQ6GFdaqw318KnZH+zHFZTzayyxDt0+nRO9JpZlZyOEQr2IIZcODqRoEFvcpWnO/+LlqckSC6Sm5t9FyqspVix4p6CEWAXyS5eqfW9U0AiNqv7rvTWCVsCadXMRHFCw8uzbm04rLpWrAOMtjFu7WC2yoUD58wMNTfkokWTcG3IhCT8PeUUDJ85/SGZN5wdJZ+e2Yz5d2Tk7dSyZ7ypYz/Sxmlx8NJTdSQa56L/ttqoxnYHoyy0J/9Q0BLBLLOXsh9mDduey+tcPb2saT59OZHs4ibhG+
 jGCz6h+6
 slsGPWq1KqsmZ1C9lo5RH/OzxzDyexyvubCgPBgPtYKjTw2yxSd8b/sO+1cKMeA8Kr3nvUAc9mrTrSr29GZ4AgygjZi68AGVoT/lVsfoHCcvMs1GVEE/2W06SMhLzTuI0UcRRTkqursbVnRTwlI4U19z4d8MrLuuwzpEyLwWmQD+rs1xkCm5gCBBKn02e/x7Tm8eL9K5DfMA0+O4hlxV+682crmt7ZL62dWbsR+cpPIb34IwPw1aLOppuAsdTnaPVAiaqseb9m6i23kSFYMd41OLUsIAjv9AZgtTtgR/8RVRtbKKggFltKFMFG8VwvJQddZmCq6YQ6s5Cn4jyAqkJUah4vNfSjXfChlhnaM17bdHCJ653cHKM/nINq8VU6qSEUtEesht3C4tXSnBrR8nCPo9BOQQ/1q66iZg9GB7aMrDvAZ6dIJdFLznIXFFj+xda6xttXk22Hlh4369+OK70pP112S9fnNQAChXrQ65emp60Gaj0/bkjMc8YIt/wLBkQJa+HEbNm4v2XD3ArLzW+0pHr1jctKqpt2Pb8JqXbbfyIuD/3lD8y9hNVmbG2rDQV2P7oEcEhCbSneDM6mVwmBUtgGpwf0gmGZtrCC2ubg2e79t7vky28odVPAjk+LuMYVvXmnR1YQ+8HzTAwcjaNYhzXsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
>> My plan is to keep reserving DPC Control in pci_dpc_init()
>
> I'd be fine with that.  An alternative approach would be to allow
> multiple calls to pci_saved_caps_finalize() and have it reallocate
> the buffer if necessary.

I'd prefer to keep a single finalize. Eventually I'd like to fail
creating the pci_dev if allocating the saved state fails, so that no
code has to handle the saved state sometimes not being there. That's
much easier if every allocation happens early during device setup, and
allowing later finalizes would make it harder.

>> and have
>> pci_restore_dpc_state() skip the write unless the kernel owns DPC, via a
>> flag set in dpc_probe() and cleared in dpc_remove(). That keeps today's
>> behavior of restoring DPC Control only after the DPC service has bound
>> to the port.
>
> We've changed this cycle how the kernel decides whether to instantiate
> a DPC port service:  The check at the top of dpc_probe() is gone.
> There's now only a check in get_port_device_capability() and it's very
> small:
>
> 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
> 	    host->native_dpc)
> 		services |=3D PCIE_PORT_SERVICE_DPC;
>
> So you don't need a new flag.  You can just check for "pdev->dpc_cap &&
> pci_find_host_bridge(pdev->bus)->native_dpc".
>
> Those changes are queued on the pci/aer branch:
>
> https://web.git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/log/?h=3D=
aer

Nice, that's much simpler than a flag, thanks.

>> The one difference is that pci_save_state() would read DPC Control on
>> every port with a DPC capability, since saving reads every reserved
>> register. My understanding is that a read doesn't count as modifying the
>> capability, but I could gate the save on the same flag if you'd prefer.
>
> Either way is fine, but perhaps checking the flag is more consistent
> since you have to check it in pci_restore_state() as well.

At the end of the series, the saving becomes dead simple: one pass that
reads every reserved DWORD. I'd prefer to keep it that way without any
per-capability logic if possible.

But since native_dpc is set when the host bridge is created, before any
devices below it are enumerated, I think I can get the consistency you
want by applying the check at reservation time instead. pci_dpc_init()
would reserve DPC Control only if the host bridge has native_dpc set.
Then the register is neither saved nor restored on ports where firmware
kept control of DPC, and save and restore need no DPC-specific checks at
all.

