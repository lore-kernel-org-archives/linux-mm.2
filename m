Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B851A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9vdZ5LE
Received: by kanga.kvack.org (Postfix)
	id 306A96B05CE; Thu, 17 Dec 2026 05:20:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B6776B05CF; Thu, 17 Dec 2026 05:20:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CC786B05D0; Thu, 17 Dec 2026 05:20:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E5D246B05CE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:22 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E58B0A0264
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:21 +0000 (UTC)
X-FDA: 85553080242.01.257F7D6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 49AE34000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:20 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9vdZ5LE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502820;
	b=kbUvpHoQUbEfA8ZkkaKbPOb4r8o+/Vvc1gzCnvhw3u36w6iP18v++uzdA4qhSV5wKXdRFo
	Cn0ILy27PypHgSncvWDP2qhAoNvq9iCg7gQUvjXIf2twhyCr7Y/dm65RlErFXOXUySDQAi
	wfgaMUsUsD2OVIBOxcTqeJFumeEHX8I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502820;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q1C59g3bo9jM7GB8zH2hRJW/k95f2+2yab+om6CpehY=;
	b=hxWFYkGoZsbuUz5aI8xcI3yLpg3oc8ZoFnu5o55KwNgZOU+aLROhsiBfqbrtGd4axJrwoo
	hHIjqx59WySu2YjCwo0Dydg4usxQNNkUyNgb3+EHTWisz/UOGiV21wkWsAiA7Ux7v3ei9U
	WLh73hU0SH9ca4GKH1uFkLAoxIs1xso=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9vdZ5LE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FC3341A86;
	Thu, 17 Dec 2026 10:20:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865F31F00936;
	Thu, 17 Dec 2026 10:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502819;
	bh=q1C59g3bo9jM7GB8zH2hRJW/k95f2+2yab+om6CpehY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a9vdZ5LEXkjeYTTsA9uHV/sAA8+9EoQDpd+lST59vQNbWz2vyzs+l324hkKFEQ4YT
	 IE72OHNOJ+RkHtyPvFAtoFLmTRr+3cEgyV2+aUxnyDFDAn9VV+kLxtULRyyCjaw5H2
	 bocxpYwYqn9uWZ1TW6cwN5OVo0Lkx05GlW+CAKT8SzHC8Ga9KoEuDXsO/kZdiEUySb
	 yRWhD2Ik+7dJb7kk15/tYBbyvf4c+g0dJMf1GBp9vZvwSUM4eJg/GgZS4zv07is2yZ
	 sHr2ElfakHr4rleukm13EeQUDUrv7wcNGf8FCcm8IBH6Xx4Y2HG9D8gN5gxMC4ZwGN
	 +j5cjzie3Y9Mg==
Message-ID: <sashiko-outbox-275011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 39/40] nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <3af757f1a9cbf82eabd265201456f1205b771314.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <3af757f1a9cbf82eabd265201456f1205b771314.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:18 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: pjm64s8xh1api9ti9xk7fo3ojikrr5zj
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 49AE34000F
X-HE-Tag: 1797502820-378378
X-HE-Meta: U2FsdGVkX1+5nxjE1Y/Gwu+BgRzsnRa+sT6rrMffiTCBmjHfiaKPh6IYWy2pGarvkME+sCV+IFUwa7pQrSX0jRMUKaT6ILvIF+YuvkSgDOvrRU2IbXLXtk2ASJN11xOE/+3/LQdreIx6rXwFuj/FVrMcNQ09ngxLRgR2ETwQvAFjtm4sh08TFFQqA1B0wxtfwGr3ZK1uFPV/GDNSSRwbNXuWOqGYJlgDTp9Bp3/0rnMGK+TgFi1MzHzivquGZ/nJQxh+gvHnOB7C2lvRPbR2eQJtEp/dPgG2pnyTAivLhXXVAeUZyawmmvcxkMBg+ZIRvLCc5U14X5Ta3QVEySlccyppgyTPMaxvY12PbqFvozbQ7ikKPDhyLxkDJ5/hMUeLq5Gdpq1K9yvsrLSVXaeFgj9Oba26d9uupK55D827NE+vrRSYZj4NH3IdupHi006OHWyIp50MTlVitgVbVxU490V7l1pH5G5J2ggWwleUDWHDF5VTEWPaY9HnMtz+xOhNRoKuPy8yHw6vxIcTh+iqrDzit38LkkrBjmzfN55ZxkqJBB2EwMhcxfpyjCFWxsxyCTDtdmJi66JvFC7iBiDW9xsExKK8pgsa6rRQHqZRW4xi3OZcWmRI326vcnNOlLTjyITrU+7+Rg5EfAOG2HwNlcEBr/VBy5++TPpyKEnuYiTELW6zYuwN3kD5WR6ZwouYRk1tya+0t0YQ5svlOyPMOhqZI8kfEGsRi5mir35NKLVzPWjT/js/HgP52OcYsSUWNNGkYuO17Z3YgZ/RVlSVapI8vwewHJdndrkO/WZjbSwgHGo1GprddTVy3dRylLbE0S3t6HE+YagcmRnBE3E4RCwUXnCSW/X1F46mNYoItewVqzjaauvRulCeB/X/jg93XLoZ9pZAGV0Bng4FfqzLHoiuITLzet+sOAtgfT9gcsj8eFJN7WpY8BuZsb6nXuzZ3PRRgH21W+Mc3ifLXzr
 j9b6t/pH
 vTBIoqQg0P8oLWjvr2JXEc4TVaIieSdsPbHHV6NRL4/gA6oaPC0rfxpo5G+qvw+DswyeFk3xhBRL7ayORcK/OacY0TWrjuCFnSr2qE1hx5fJhypASoJO80uKdtDztmXI5D7cnU4nravmeFTGmiWYqHTxMKlfVXJuWiMSf2wZLRdwRHDkkiR8xXza+7P3b0cFWG321EbNesHAaOJ4rqy4fBYtDlI4wcSlYXwOQ/wNoTs85T9D+QVWPp8R+y5LIs37XUDVgim7xZNmFp9pmnbgGt2DowTFu2WD0wlXMEdS4RCW2SGrXrHMYIhwy7dHAY2NFyyhtGoqDlOWwcZ5zX/G9CTVc6c18cxqPyyHJ3M9m650bu/YVDTqQUNAsTFLflLM+XH69OYU4XY5NB2dj4ye7lVwOFypTRz2xeJZR8tVCuS1oD8KBakvN4SRbwvWFGeTiq4VgtOe5eqCpVgHtq5Ko2L8aCQPMhNKVwyJmAAHgFw3XH3AQ/GSIMtRoD2pAj3CzezL8SJnsdpNKiVljtO6aquJ2BxoIbCGPSP39FqYGBZ6g4hkIYcPCR9C0BosBW4Gm5xbP/QCnAX7sEWOELn2yLfUAVqbsI9TMUHzMkDbZnWPjkYyGDWic7jgS4BP9UkhV5mMV9trc/+KyBEDUFUAJz3W4/KZ/eAv5GBi/Vl8FbGYLLsTthTHdVbzbL0rHVk/pQMlq3aOCtvsdQTQNzFjWCM58C5dlRF6JvWe/EhG474cYSoKpe5oNCe8npRv0+Knm4o6KhtEdHAXiy5uXIxr2yELFSqOVyJv/EJQVw9TuCSjPix7uv+v7eBWfmMUjFp7fIg0Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: commit message misstates NE_UPDATE_DEVICE_CONFIG
  as full update
--

commit efe319ea8b3ad51c87f398f26bc36dc5597a8823
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG

This commit adds the NE_UPDATE_DEVICE_CONFIG enclave ioctl and the
SLOT_UPDATE_DEVICE_CONFIG PCI device command, and reports
max_config_update_size via NE_GET_CAPS.

> A virtio device reports state that changes while the guest runs, such as
> a network link going down, through its configuration space. Nitro
> Sandboxes let the device backend in the parent write that space while
> the sandbox runs through an explicit full-config-update call, which also
> raises the virtio configuration-change notification inside the sandbox.

[Severity: Low]
Is "full-config-update call" accurate here?

Both struct ne_update_device_config and struct slot_update_device_config_req
take an explicit config_offset and config_size (up to 64 bytes per call), a=
nd
the UAPI and kernel-doc comments describe NE_UPDATE_DEVICE_CONFIG and
SLOT_UPDATE_DEVICE_CONFIG as writing part of the configuration space at that
offset rather than requiring a full configuration update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D39

