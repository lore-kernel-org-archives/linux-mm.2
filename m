Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB8A0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS1bQmIm
Received: by kanga.kvack.org (Postfix)
	id 04D5C6B05BB; Thu, 17 Dec 2026 05:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01DB26B05BC; Thu, 17 Dec 2026 05:19:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E27AC6B05BD; Thu, 17 Dec 2026 05:19:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A7A8E6B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A201BA0272
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:57 +0000 (UTC)
X-FDA: 85553079234.01.A15B5A0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id EA91B14000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CS1bQmIm;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502796;
	b=BI7km79MiNfLuTAycXhMfirDtyXqXr3TpyMOy7v1xBJdUJCNHxRRvaXSGG2vdtC/h0RIqS
	JcZHGgNWNgGGQYV0e6RNVLaYNBEKfYOIq7UP19G9LSPd/R1OfhvrKDG1U9bRq5Q09kVquZ
	GjDg3+uVWvN0y0DDb1pG7vOrwTPYYvk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502796;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Shqr4yKaV6BuYEAvo7ftmlNxcyjZg/b6YBs2+9gxcCY=;
	b=AbA4aICi2PVnimYRMYYrffuaUDmZZeD6DJqDOjM5lMAKK8apCr1qp9WAL5Pu5yjZzkXjwV
	HgE80qOFuGnKb/EZ0bttRB1uy3R6wnChkc5Xg6wpGZkaq1pYq8J2Fn/YeXCTEe4Q+VcbbI
	rVRQx8dAKfM0r5IEoGgxbfNiLlRi+wo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CS1bQmIm;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F933621EC;
	Thu, 17 Dec 2026 10:19:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C301F01564;
	Thu, 17 Dec 2026 10:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502795;
	bh=Shqr4yKaV6BuYEAvo7ftmlNxcyjZg/b6YBs2+9gxcCY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CS1bQmImC4IbPOh61OYZRQwIWjDHPunfDGBjIBBCxWpE2ZLj3N3WtjCcM9M2wq1I2
	 edu/YCN0Vv5C9237J+bbOtbL/iQq/lhZZnlXfq6YxCzQegQRVD5CuuN4jd8M0hFGN4
	 E5St0KcVPuIuCXg8xXyH3NB+hmwnmrgDXXbgXdw+XHn2PY2CVmJO6GXBhZlk7Y3/8m
	 MfYVprUBJqyPRqnT3+AZy/IEa4xs19KbbbDfTESC9AB6ooSsZketWDpwnA4mjHcG6q
	 1/u6tk0V7iEPgTBG6LIT1I8ZaM2A5qN7gikF51fAGMfwwXppl8S1npPU/teC9je0ED
	 0rzXIHTtQY8Pw==
Message-ID: <sashiko-outbox-274990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/40] nitro_enclaves: Donate memory for the slot
 pool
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
In-Reply-To: <386e072b0d4acf728abe8984fd18a3631deb52fd.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <386e072b0d4acf728abe8984fd18a3631deb52fd.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:53 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: EA91B14000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 7px7b4pzhw8m7twex37qsx76t75hmm1k
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502795-513459
X-HE-Meta: U2FsdGVkX19smI/QkWTX1JzCoHnaAmQoTwp40kQrqF6Hp9CeAm/y7zLJgbkaJUmPFRr1k3eLDqqlJwC1fBbaukATrV0WLA8wj5gxmIQou3iaFlJXVbmYqhCd/CepJp8qVv0LwXVf37xfHNs7Y36G+Qvi7eMp+kT9z+xqmYkXP613MK7IYR6Ej+pwL/O4NtdhLiZQYNeXuJ+bKmHWL6lj3f6Kt8nTl79f56/nOzjF1ZhzEX/vGjd109T/A5HZceP4QlmFWuYPVQy6yzZFvwps0jMTa22OhZhfj5AXZ85ogPvHe7+vXoWAptdv05HAX7OzAOoZrgyMj8mz113VyUznicqqc8S3kXwZGuW+LA5ebI/0aZJnv5k0VjzFWpXLMceJpB0oFc4EH4kPbKnZxRwLGHnh9UN0G5InOJMl4jMhwV4M/QIQlqn9H8uBNwaKnJwV0tI4O8gUVqETuIPVn5P5uPqnDQzw+377e7/PDRjB3oj2hLlNhIyZqyJLruQy4O4dZ9OCVnBpAg0oLi4wwrVOXLD4I2oFkyLlfaLgM16L0a8cdvEdla7RuNKvRBrQF195lPfDXzY3JzrH/z8e641H9DzBleVCweOCT7GA7LX6R0KnoMwi70Bq/opDqOqaVjLSr5E8/fFsFxZroYG6nWfVyhsYbE5WY2vFSJw6r9Y7nllC0cghZFm414xHsAGm2ayDajY2rnMdHbfUiTamKu4hGUZXb+bk003A/Ncwd5Bz0qIm7qADWA9JiOJyclOmEMb9zY8BGKsqyXqEB0vJtU0BFQKOCLyB/wLLbIYn2yB0wnAYu6S8KMYuIo9XVrtQxCJpa0OF0+TFIEkIj2KSwrDcVoalFqnOEhEZqBt9HpNaXRagiZvagYoSGE3PfShVG83E5hMk+LLy/TLuqMqqi5It8Ppm7QtBc0cl+gayXyD7MSMy0iwuDFHQ1GgIjpyt//9PVRygDm3HmlUR4JL2wz3
 Ljdiqxjn
 zl+/CZofmvG9S+E0udFVRgij83Ef6RK8Hw6gtbgCyOfMrFU3VnnavPSa8rVGOVXsJPD86c51Fl2gwa8zLLponadI2C6JrXYRoN6QuHX3MSskU3pPTQYQQ32xaeMQS9qdq4ABjx53JyveZNYUcHEfryIfRBrw1L0e/EW8hVqQCEGKqH2ZcI3fv7AKldhiOLEgMLC2hVf/WgvuM4QDguXL5Fi3do8LYx7moDyq9JXFZZYL0MJH+hYvVMHStsYLP+VzeTat/Yk/WvvfFO/HpVNay3l48/pvXJhRF46aqeaBOlYPBMLEpkesgF05DhiQg3cfVaZkmJUKCA3Cj/WExvJ9NsKbWI0Xm+dM6RjxO+9fbS97cMyX7jKUqQ3CMUzwsHd8arsMUr2gx7Qz9MJXilZrCF9C1kQodU459UVreCLDysmf3yuh+wVs9it1XsVkjJTrgKeSCcNXFKd0t2ymIfU20kLrG4G6o1OKFxTZuvBUIA4XkEWpIeFtiHlvAf8tK1vUO3Ck/wdvd4flOPVaYNDRfc3MrxDcLBZM5cRffK5E2QA/69sVfTN/0awTd49fRfh3w26hkjWNLRkrjF/o80IpLYgkiw3oTl1Co7vGkHuSImBC9VPp6QsfYihf+lmMWSXU6tWEYBDAVNL5HNsbSd0bXuufZqYOTP6hBWLMI0UyPbn+/mZfWi8P/1xzhZ2F9vzU7j/atE8Fq/+Fnzk0eLjhRwv+XPG44/Cg0pcev3u/oDdDj3kVV4HLcn7h8V32Ud19CDwCJa4QirJGOq5hxMBpLzaErm7drPqtn/uOB0EUK+HTehOtNKCqudA88S/U9yiKy1DEg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nitro_enclaves: ne_pci_probe() ignores ne_pci_dev->failed on
  pool donation
- [Medium] nitro_enclaves: ne_slot_pool_donate_base() rejects
  sub-PAGE_SIZE base size
--

commit 8c21594c933c424b1f3212a8b96f4e50e522a5f5
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Donate memory for the slot pool

This commit donates base and granularity contiguous memory runs to the
Nitro Enclaves PCI device slot pool at probe time, and stops and frees
active enclaves before releasing the slot pool on remove or shutdown.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index a4cdc84bfd2cf..6f3f5390713a2 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -649,6 +665,281 @@ static void ne_pci_dev_detach_enclaves(struct ne_pc=
i_dev *ne_pci_dev)

[ ... ]

> +static int ne_slot_pool_donate_base(struct pci_dev *pdev)
> +{

[ ... ]

> +	size =3D ioread32(ne_pci_dev->iomem_base + NE_SLOT_POOL_BASE_SIZE);
> +	if (!size || !IS_ALIGNED(size, PAGE_SIZE)) {
> +		dev_warn(&pdev->dev, "Slot pool base size=3D%u unusable\n", size);
> +
> +		return -EOPNOTSUPP;
> +	}
> +
> +	nr_pages =3D size >> PAGE_SHIFT;

[Severity: Medium]
Should this round NE_SLOT_POOL_BASE_SIZE up to PAGE_SIZE instead of
rejecting unaligned values?

NITRO_ENCLAVES supports arm64, where PAGE_SIZE can be 16 KiB or 64 KiB.
If a device reports a 4 KiB-aligned base size smaller than or not aligned
to PAGE_SIZE, ne_slot_pool_donate_base() returns -EOPNOTSUPP and prevents
slot pool initialization on those kernels.

Since SLOT_POOL_BASE_DONATE only passes donate_req.paddr and
slot_pool_base_nr_pages tracks the allocated page count for
ne_slot_pool_release(), using DIV_ROUND_UP(size, PAGE_SIZE) would handle
any non-zero base size across page sizes.

[ ... ]

> @@ -734,6 +1034,29 @@ static int ne_pci_probe(struct pci_dev *pdev, const=
 struct pci_device_id *id)
> =20
>  	ne_devs.ne_pci_dev =3D ne_pci_dev;
> =20
> +	ne_slot_pool_read_geometry(pdev);
> +
> +	if (ne_pci_dev->slot_pool_max) {
> +		const char *stage;
> +
> +		mutex_lock(&ne_pci_dev->enclaves_list_mutex);
> +
> +		rc =3D ne_slot_pool_donate_base(pdev);
> +		if (rc < 0) {
> +			stage =3D "base";
> +		} else {
> +			rc =3D ne_slot_pool_donate(pdev);
> +			stage =3D "granularity";
> +		}
> +
> +		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
> +
> +		if (rc < 0)
> +			dev_warn(&pdev->dev,
> +				 "No slot donated to the slot pool [stage=3D%s rc=3D%d]\n",
> +				 stage, rc);
> +	}
> +
>  	rc =3D misc_register(ne_devs.ne_misc_dev);

[Severity: Medium]
Can ne_pci_probe() bind a permanently unusable device when a slot pool
donation times out?

If SLOT_POOL_BASE_DONATE or SLOT_POOL_DONATE times out in ne_do_request(),
ne_pci_dev->failed is set to true and all later commands return -ENODEV.
Ignoring ne_pci_dev->failed here still registers /dev/nitro_enclaves,
occupies ne_devs.ne_pci_dev, and returns 0.

Unwinding via goto disable_ne_pci_dev when ne_pci_dev->failed is set would
fail probe cleanly while ne_slot_pool_release() keeps any unanswered pages
with the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D18

