Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4CF7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF9O8M4/
Received: by kanga.kvack.org (Postfix)
	id 0BC366B05C7; Thu, 17 Dec 2026 05:20:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06BE76B05C8; Thu, 17 Dec 2026 05:20:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9E596B05C9; Thu, 17 Dec 2026 05:20:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BFF766B05C7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:12 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1BB8840283
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:12 +0000 (UTC)
X-FDA: 85553079864.03.0B5BF12
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 70C9720010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:10 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EF9O8M4/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502810;
	b=dqpGX86HfLb5gI+XdP2c58yioPp4J+HgBu4pv9F2IPPCo8XeqL/PO5M9cR63p7xlJAqiT6
	auDiqPDO5CmUhPerYky7reQJahxJnzKEYLosesIaTjfEpHScDdpFWybkbdSAp+Jw5w3p4G
	gNXX39HaUzvxRdYoYWprE8X17P1qbIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502810;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K9lP0/gU5RycJptyIiskKudhgEbmiU8S5E82HEvKrus=;
	b=Vpbl/pfFePMOaMq5zZ4et5iNnDxz/e4wRcNJEQ8tA25YlhrcDHNaDtnQLX4ULDZsQmFMxV
	xlNjB5Ws5MICBHzLRPYF6Ye7xCLZaSrW07OrpVtH3aez2cs6DwgB7caQaH8NcAXC4FsrWs
	7PHqH1UAzL/u3XDIGerbj6ed63awaUI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EF9O8M4/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB4FF62281;
	Thu, 17 Dec 2026 10:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D6E1F00936;
	Thu, 17 Dec 2026 10:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502809;
	bh=K9lP0/gU5RycJptyIiskKudhgEbmiU8S5E82HEvKrus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EF9O8M4/36Xqecazx8mn4ubS/fTZs+MX7yS5AbTwWMAWNaoaHyQcjjR+5uiQsCrX4
	 So3kMPLSpDeBMBT1LdrxpRtnj6/NutKnJiTKKcRFP2ydrdRz3a/rvE5/9tFOk/eNfg
	 IUpzmdA7rT0sI44cgSqC7KZtFADinU84H2z8o+cETHHhLjCKEdgwV31ecyQTfr6566
	 /moK/3biL404d1ixTj6Bco2pp6cFaK1cIJDLphVd1FKlTNq44OlC3z2NVjWZASM5uc
	 c68MzEY2fqyq06IWLchpW+yXsQVSRXxmOQV8RM/6Knc1h3pG33tw29rEi2kJyeLbbY
	 Ac/Q0lFvRWJtA==
Message-ID: <sashiko-outbox-275001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 29/40] nitro_enclaves: Report the device's info
 notification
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
In-Reply-To: <8926b8ea5b6600c8c8d6551c0d6333c708541ed9.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <8926b8ea5b6600c8c8d6551c0d6333c708541ed9.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:08 +0000
X-Stat-Signature: k9g63bgku9yank34qu8hjw9uy77e8wyx
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 70C9720010
X-HE-Tag: 1797502810-533547
X-HE-Meta: U2FsdGVkX1+UyI/Ix3QgyWkPxM1/4yirCDuqUx8uHsbG3nN0lZqIXKFcrJAKHj0eThNEI6NA039DueJNwSfTeBB1LHkNpwLb+lTZnTC0Om9MEWk+KU0VzOXsSdxaZK8FA/gRNROGhPEj08AyAgK4T2/9HBlrpDXkAjn0irQA1HZDwEbgXfu6ms+erkz0kghsXgdmQe51QfynH9HIcoDdkvEiLRJOTZ7Kr4lqY0EizexjfnBJObLCXrmSt8sHpBZOC+gFeRGSGSRZjnCJ50g3GtA9mAxW3hkc25dBPkikwqVITYlMiFksSsn/Vv0X8d0byd4eb7R8w7cQJdLPKE7TY+YnrFW1KVyrqo9dVJ8nVYSxyEyAZnrFAphaH7s9BSfJAQMsD6r9GjUSoWQR6KZQT8ukPuSmkeW1RkIxLmXgvPamwqn9Kuyne2te+5NEMmAI9xIPwYXxh+gnChgMHt99hvVSnt5jhEU488ZUXEH/Ye/SB1i8LiBgwswg3GnWZOVYt8nqNhqYGkFObaeMQrG8TeLU9zq4byQ/0WDDqA65bg9/j5I2fjKvunLdHRmEO+P/dzjHzPjzONtqM/YqzhHA3OIn2owoCnDany0SQTcnPAF62exBO3LOzBQszl1figfy34VEjEtyRb5fCTzvKEzfMuZIhK5AXo7UpZ6k6RN83r2tNn81xfmToTFQ2N2kIgxG7KjHPb3Zn20aZQh/P7nfhrB3IPtm86Ul+xVYCXiPZP0vDy5bDeeHoDQYRf2Ka34BGEuH8nA1v14ctiFUbsXBFVpnrq93mizyKFkxuLgHGEUsTzjkKuLE3q40NgMacfxLqLaNwL5inkFYcVIxDvtE06Bb/cllCLunqyt01Qvc8mybVsGkkRWca0E0EDJUklhIjNSwW5RLsbdPZHWBIFinXJSimG86YBFEBVbldnoS9vs+Mc1YA1f2VPqg3jvHeGD2YCYfC3r1X8o0yh2Bvnv
 iUsiWmMy
 UJLDUx9qiihVPP7lhCXMj65hRP3bblAG/OZ0Xf7HIo0JfXBXyqRtkxgrDmDGuho9Hd9fq0J3NwWAuBCO7nJCixDrWn3r6bSYdCmoUpDnoMezEB98X0B1izeHlXqCFLat3zBigUrXb+pQNYqwoZW0xCL3HmIIAJ1lkAFSRgKUuwsQN5IuK+9wnxFUdVWg1agqm20ArAry4iPaAVwtlv71rX1MnaJ4cuEHIZW9cx9zW+5/YyH5o6d58br8ea4lCjwz4I2953C7/V7oq+Uz6a7z7Puw67aJsBm6+etm6p1pOe+TJpZoqALxtZ/bJWfKBN8csu913jla1BkL68iMZmiFyEzEtunsoP5GnqRWWWjNOIlOD0dtOv58lExkz472ZhWYho52yZ5+qjGcVxwlwllU2yqsvUzD+QUTFRswUUc9Da28q6rW3g3pOkdFmIYXN2s25sW6B/jGJ3AzXCWy/p7CxwO/mh2zRs1hRGqIY75hhyTqslNT3NhMdJUfXRzMwkS2TWOwHt//11kEISSPs1R4ApafHvY2Y6D1gRfCAdIL5t09W0zpGQ+I+N/pet3qWHUjqcReFHSJRHaqrdmmr5/y2/lF8cVAi0vLFHFippm5TFaomeFErkuK342GqzzppfqcuA7H+9Dr86FO28BfwDdw798KhxjQ0Gp2n/yyBDgtoqTwrf7g0cPZyJZ+smv2IWRwflJEzNa3H2GXaPX7/LzuG21mCCMbUabDLV7i/ei42g8E8gh1jD21V4KcYAcG6J9uCg/6rWHjnRzFe+nwORrzsLzN6HhC1pcTuk6QdV+qGaOyiWqWnnamVfRZF2aRIfXw/e75K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: stale mux bitmap bits not cleared in
  ne_enclave_free_slot()
--

commit 460bbd4ba01a235a2d076d04cbaa4ffb4a63eea7
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Report the device's info notification

This commit reports the info_notify_index field from SLOT_ADD_DEVICE in
the NE_ADD_DEVICE ioctl response and allows binding an eventfd to it via
NE_SET_NOTIFY_EVENTFD.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 5281b9d3ae2ca..4259dcf154f08 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -5138,8 +5142,10 @@ static int ne_add_device_ioctl(struct ne_enclave *=
ne_enclave,
>  	}
> =20
>  	args->device_uid =3D cmd_reply.add_device.device_uid;
> +	args->info_notify_index =3D cmd_reply.add_device.info_notify_index;
> =20
>  	dev->num_vqs =3D args->num_vqs;
> +	dev->info_notify_index =3D args->info_notify_index;
>  	list_add(&dev->list_entry, &ne_enclave->devices);
>  	dev =3D NULL;

[Severity: Medium]
Can an unbound info_notify_index leave a stale bit set in the multiplexer
bitmap across SLOT_FREE?

Legacy NE_ADD_DEVICE callers whose argument ends at vq_info never receive
info_notify_index and never bind it, so it has no entry in
ne_enclave->notify_bindings.  When the enclave updates the device's info
page, ne_mux_scan() leaves that unbound bit set in the vector bitmap.

On teardown, ne_enclave_free_slot() only calls ne_mux_drop_bit() for
entries in ne_enclave->notify_bindings, not for unbound indices in
ne_enclave->devices (both dev->info_notify_index and dev->notify_index[]).

Once SLOT_FREE allows the device to reissue that notify index to another
enclave, ne_set_notify_eventfd() consumes the leftover bit and delivers a
spurious eventfd_signal().

Should ne_enclave_free_slot() also drop the bitmap bits for all device
notify indices on ne_enclave->devices before sending SLOT_FREE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D29

