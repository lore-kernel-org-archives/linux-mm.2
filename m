Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C54B5606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auoyp1HH
Received: by kanga.kvack.org (Postfix)
	id 354386B05C9; Thu, 17 Dec 2026 05:20:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 304D46B05CA; Thu, 17 Dec 2026 05:20:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17ECE6B05CB; Thu, 17 Dec 2026 05:20:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D53E06B05C9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 29128A7AF3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:15 +0000 (UTC)
X-FDA: 85553079990.19.09DF799
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5A8E81C0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:13 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=auoyp1HH;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502813;
	b=zkyp74PSIHn1ztGUxGAZ7Am/m8PUoThE2jIAGYv+WYJe70j0fBdy2Xl4klrB2aDlwr3G47
	N3uKSfi2uIy8eqAAsLUMcY3Z2NCdEUp6X1e55mfEYeKyvVJIw2LmPJlX6gDS/MBmxFVKHQ
	VBB8vv05dKu+MX9iE37fsu8BaeUo3Fc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502813;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3jJ3tVo9CSvC3wCTcv2XFKbU5mpXd3P4/WCnzSsjDt8=;
	b=d4ZGFvGiPPT3V8gMydohbrajsSbI6vT9lGZVIuSGi820UiolE9AW+slfkmsVNfp+RH09mu
	E18PLDjCOCLZm9eSkcgckKdYmpS/PI2di29kdZaTQy5sZX0LpjhB+EKzPzwVfmdR5GXm7v
	VNO5zOCTEvL7wtx41NDjl2Op/nL3kBg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=auoyp1HH;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A2DDB41AC6;
	Thu, 17 Dec 2026 10:20:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF531F01564;
	Thu, 17 Dec 2026 10:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502812;
	bh=3jJ3tVo9CSvC3wCTcv2XFKbU5mpXd3P4/WCnzSsjDt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=auoyp1HHVBf0fcx30uW2nud4SukDbpWzuYnAbZ8Ck+5AxZjio161IMzQuZ4LXDw0V
	 p33wkvFVv8YmhXTybwO2H5od2pvtCRC8aVM1mlhQwSbzVjXskp8tDRpEEm5OcLDYmD
	 UR44Kjqv1UM4SkYveTuABbKrnyPjT69Dcq7QWn1faH8NXSJWiwTbLDdfXJwmjB0yVK
	 NWwULlfzrBOzMEUscZRL+V/d1xSqu0dLGYZe8ImHoiHYrxTqFyPMw7mh1eMEhlZ4GX
	 NxzkHs+u9jedHkodD74lnHW09oU0qaJW173/JQT6PFWkSfSN2P2SuPVxQJm9MoKquF
	 58mYJN4u0fw3w==
Message-ID: <sashiko-outbox-275003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 31/40] nitro_enclaves: Map the doorbell window at
 probe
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
In-Reply-To: <de2452d99f4ec8f95eaa1b2f810b9550e97ab8b0.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <de2452d99f4ec8f95eaa1b2f810b9550e97ab8b0.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:11 +0000
X-Stat-Signature: n9eb5dthr3kqqcahftezgdxr1br85nms
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5A8E81C0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797502813-758313
X-HE-Meta: U2FsdGVkX19pEPgDFFSEpesfYXjUyog9/Iw/mUkURoyN1Fxyz+UMi40E/BTt4yvdzqaHzbuzojirAbGb700hIsaFsi5h07Kqbtov+Hj3eZlgne/N8StD0UJDzFJQnsyhEBKdDpO0GGwusd2tjexaItEfsKXX9vNV5U6WKnV0Fp+boK7nyuHynFhUybFO8ok95S+DMdOTEpqi1obJ35zHofXZjAmZwm/+GuFJFIIvQJuaGR2vtudPM4etal6lll1Z0l0gSedN9zBDsWQ9rHvYsgKNb0KEgrZxOcP5e6/eUVfSW+Abi/9d1rgi6t2z9WhR4gT4UFNGzZMh1kbX4mc4wAqU2xq5f4aXRT3T/z8/nd8qdzBcac7Jz7UIPjdVm17RsLHoIE+PCusqlKQY26WtWEEg0sZPTP5+TTKqwjLE1IeoJ3UV4DlGm/YqnEp89GOF2vq0Udu2TYQoxJF1CSPcFckl7IJHY+mT8EE/mkpSQAKI7/nldaFEfJf/S6xFXolOuLlPT1gCt3XgV7In3OiY4oKqyena0ltWbWXmoi1d/0I/QM1YKFgleE8H/79JxfEzWopGDqtbAgA5v27ph43TM86MGuAXd2XkOmhozTVK3IJsMn9nC/8GFI9QWex+ZgM/B1F9mbVz3ZsD1Oyp6Hwk+Ln53an0nidn/GW0E17IbmHoH+UyrqSF+3kFPGJenjp5FurP4m2CeE5NEIkrVpw9bIr3fkbHv0T6zEX3Ep5t5n622a8tfDvTRj5j+Vd8GNxvt2gAdM9kunHmNY9uazsYVuxRfzR6jfArvD8mSaw3SNtdmqdbemu4yZy6hfscMXuGgVHqFhF0hkXW7R+gV+I8bTeJRnrlLSM6Cpyb/2hNClw5bQPrK+JOPaAnGN85EchgxF1MwAoj+8APoaGjCeGCdNpnfQPq9UO6eGTpkiQ8/jf6sBQiZK9hcL1maWHde3mfvqopo2UbylVlotsyCZQ
 bfCd08ax
 bdEQAzMpvULy5Er6BHPA7GQKbmYG7yXfnuWUhswmbkYAJavO6iRLMcgT9XNGA2V3gyzfFUHzU6QS6FjmvGkjzcBkr1ysmB6dLV0tiPItFvbu22xow+63oi5pbIZsvBwpzpiIwUcdwIcHnKkJ5ZVHPQNIxTnnLVo5Ihc+V+WlL/MWSQisP4eibprsUzq9k73nuq0M8mIRBMAkctJI77oWtIr7sXddnhT/1CiPvv30u2szRvhLpeorUIQjAB9cYEHN7PejZSm4gApwFPCjfl5Y1yDK3jX80KRjSvSOKIadiqIaQisuv26xXN3GF4L53+OH+kVKgTvcQJG7LA+TSdvV+7dxK4U2MWSwKFcMr5sFEMR7QSlWmr8ch7WDbp5siNx1qP503zref+XmtYhgyyhoMw2e4aPpEYISahqPCi/el4fqmn8xAAmCaJEsiNokHfpuQx/cUMDgmLlx9SBMw1w8FtaryR07D3t8a32JODokuvdbCpqN0pSC5lF9vFL9hLUreN+Yd9LGsZyKwdDxtcA8z3X18/yADIKgXB4AJSwQdEmoIM1mITf6N2uwDjfGE9Oqa2ilvD0N+SFj+1JUGmcTm3EiMEGA5Pr3GJ41X76FCTFUuuKCwdiT2o8gryVhdvUl+efpOkQf4Cu0wY4TSYC49O2/Q/oKTHaRij0nPxqB1+2b9ASkU6al8a9MtdFtHPxI2Q4KGDxzTq57LBPIzw+D7U0+T+tF6tZlgwwuQzyOcI3D3vrtPdzqJNZwoJTlz+yCKRQKCtGqCxk5qKAvnNIyvgEF/SxfE2qNL0I5m8PYjfCQ+rnLwOw1Cqs1h33HDHAqdpFMO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: silently ignores pci_iomap() failure on
  doorbell BAR
--

commit a4fd9fda737ffb540a1572169b16efab0e22067b
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Map the doorbell window at probe

This commit optionally maps the virtqueue doorbell BAR of the Nitro
Enclaves PCI device during probe, records its length, and unmaps it on
probe failure, removal, and shutdown.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 096be948cba08..8c70f7cdf35e3 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
> @@ -2010,6 +2010,15 @@ static int ne_pci_probe(struct pci_dev *pdev, cons=
t struct pci_device_id *id)
>  		goto release_pci_regions;
>  	}
> =20
> +	/*
> +	 * A device without a doorbell window serves every enclave operation
> +	 * that does not involve a virtqueue, so carry on without one.
> +	 */
> +	ne_pci_dev->doorbell_base =3D pci_iomap(pdev, PCI_BAR_NE_DOORBELL, 0);
> +	if (ne_pci_dev->doorbell_base)
> +		ne_pci_dev->doorbell_len =3D
> +			pci_resource_len(pdev, PCI_BAR_NE_DOORBELL);
> +
>  	pci_set_drvdata(pdev, ne_pci_dev);

[Severity: Medium]
Does this silently ignore a pci_iomap() failure when the device actually
advertises PCI_BAR_NE_DOORBELL?

pci_iomap() returns NULL both when the BAR is absent and when a present
BAR fails to map (for instance, if ioremap() fails).  In the latter case
ne_pci_probe() succeeds without logging anything, leaving virtqueue
doorbell support silently disabled for the lifetime of the binding.

Checking pci_resource_len(pdev, PCI_BAR_NE_DOORBELL) first would
distinguish an absent BAR from a mapping failure so probe can either
fail with -ENOMEM or at least log a warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D31

