Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2453E606A68D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfUZ0wsa
Received: by kanga.kvack.org (Postfix)
	id E82EF6B05B9; Thu, 17 Dec 2026 05:19:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD6D76B05BA; Thu, 17 Dec 2026 05:19:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA0816B05BB; Thu, 17 Dec 2026 05:19:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 17B1C6B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CAD8E4027F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:54 +0000 (UTC)
X-FDA: 85553079108.21.736C167
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 11F4A180004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mfUZ0wsa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502793;
	b=B0nigqU9VIxX0yQjsDVgMMI+L8AQuSDGVHUno0uC9gZGrMRf7na/PU65Q+RpJRYIcS5C7I
	i+NZiHLHJtpHpvdolcXjG6+F/kdb1M+mecOlP7gHfREZ+eBk3pvvoOqcQg/TJyUHTNr+oV
	oVCTlmECPAfNqnQgBb8qd1XH/HH1o9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502793;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RJQSiu2BsZd+CE/TPnivFm2MxRQoFWx2rep1opwFs08=;
	b=DT0NJLgQ2m+tVXAhjWXtrGoq8hLxAiaCM1fm1MHs1jMndq75icENKzCvCtO5aXhHTO8YkN
	19QeJh7ba1TCV9VpC8e+7TpqoNZC231q+c51SNo+ROC4YeeGkBCPjBwZ8Jn7nAY9/IRi5T
	M7U2u1CgqgKrNmfE43WaJLLucyog44s=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mfUZ0wsa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64D8C40914;
	Thu, 17 Dec 2026 10:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6AE1F01567;
	Thu, 17 Dec 2026 10:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502792;
	bh=RJQSiu2BsZd+CE/TPnivFm2MxRQoFWx2rep1opwFs08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mfUZ0wsadRTw05HBLzrjLEjELoFE5fs4GDeFBioy+0pRfDWMvs3Lov5k21YJ0K2X1
	 7yE9iDjXtiC3MYwgJYf1sxwMGXX1PQp1N52qdbuJojZaDWE9eEYpa3yOPdVY3oOEei
	 QHxf8EJJ9nlP4eRO7NXeNPEk3RSbNeKA3XDcUAtWGZ5ixjrcvrPt9LVFc0MbJHBtKT
	 VwqJSXCzYXyO6SxEZ61kbaYJmQFUGjnnBhN+0/w19Rl5dLheKPQd5jwIj9RjeJpExG
	 he//+/NH2MY7UboYxVVtKimZBMTXutGkmLlBA4esCzUOlEfJrE1aIDbuzk0OyKBi8I
	 bOxzJEs09grzg==
Message-ID: <sashiko-outbox-274982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/40] nitro_enclaves: Add NE_CREATE_VM2 with a
 launch flag word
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
In-Reply-To: <988d9332a9e21acffbfb3d19537233900e454fa1.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <988d9332a9e21acffbfb3d19537233900e454fa1.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:50 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 11F4A180004
X-Stat-Signature: n7en4gckjumuafgj8355ye6m1kbx4qya
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502792-139180
X-HE-Meta: U2FsdGVkX1/knuZ/ieLGxS/7/k+uWL2oh6Cjc8JXDKQK4GeRVokSusdb24CP9qvNinFZVe6oqaWEQ/gxL98z6VIvanKFa0E6p0+chhVK47FLbvhkvkaMyXl/9H+iRDinOJ595EUeLmaaeUZAc5hwXpBoRv+k3ptOROqjQMZVp/gnJuKk17n8JbDYdYo5Lf9Jm5KQ+hOa1B+O0O9Hu8iI8Dh8H3FMZC1frGn/Op3L+CmF8gTJDKYRSaqAgxV0oAmACIyuwE9bb90w8GLVAOoqk74pWgdUzUObS5AzQ2Uz38vL4n8UsBdhe9HvlhzO9Scv+FKMkgZrUjuctv7kd096GRvplNSIWYKJ3Az8j/QC/IVs56iUobfV94NN6fSxgT2pve0sbYwLvSCqQcOykBXur/B4ezNB1ymlSQ8RAVdAXR7XQVH4J/ci9DhlIF98BUhnSK4fJ26sdiXF+M+hK980sSxEvPMBoXY3R+QJkm//8secCyE6oeObrFH+DFjhMAbZfB+hwttc+4l9FD4Sfrd7YOwdt9goU0TlwCiWQR/MPJ0yhp+J7VXY10JCJrFE6phpZYH8Adgy6+gA0pKJYNoF+Lj5SruvMpY+3YpY2ExXr2UjZXicFAQ3LCKgSsu61dAKBxAZlp/ASeqomspDska5SGFKCdux8/gvSCpQr5WqRyckYaFYxNE+WJHfAB7BlsCns59FUXje8nA1Me4Ou4SR7WwxQC7hNY5dUu1Z1pwpADcVzJ+q4R02WB9u5jP9DqUIXE3LBT0T31IOQGAG56klsH5NfApIXDy9c+W25Uy22XpW7GlTKVqY5Hp7WGuQqzfCwcIMAmdWPnkvy2nDUNrbYFSGE7A6N8yHXtP1pzvReCWJuxmMUwBN6+o00XEEy7WT0wv0kQ4/v1B1tCvNtL5YYDbRT3j0n6dferh3CQ40dfm+FiCfWmyDa0cucBrJNIZcf6gYSfmbAKArjMbO16Y
 Tao+bVit
 NHPXSlsALYpKenhUwyEZk8tpVtLfh8bG6IhmQzZrG4ipY1eI8PRAXF+DYc11po2Srr9jpFVnUczk8acJWUo8BXsBiCc7Vcpiop0OKPvgjO7ZHESTxuN3dlDm6DlToG+FGEdUfenGtRUW8zXfWhej2L2rSp34LAMc3p3qsi0A6uF0DlcYrAvOpMhYmHHCeWzY7aWxA/ATrDzWZPenCKExipG4n7R39PNpI9oF4R7gGbCnJQzZfWQ01LJs+g6Djg78/WfeoITv2/c1TfyRFfKL6xttoqq38vwdwgsdYLPQRaNXgvouOdf2Hkgox9JwN2OBP8YPSbp+RMA33zSV9mP3wl9u7mcqZ0t+dO+YIAbjg4yTXN7IFgqyGO9pPwHALpwO0qUzln9KmWpM61MtSGDY415/Klub2Vw7IapaN5s0CghvRSDS8wD3PXD2SCskYVZ8dzHNbp7bHSEXlPaOEqo6ALe4fTbflHtY5V7FqGknzsoOHMTQV4YUz4nfi+O1uoqWH4eamTO1xvaI/7bX5Gve0G4GDLYpCrr9SDOVrp4i8954G+PZCC55VpGi8jkblEhi0PR0XJGrpfemdyPS3A2woDUV3xiFLtGu1x9OjIOxHovzJnDCgqMMlnhc3YT5Q4ZJtNf9/MT7cnij4+FSf8DNJLZXM3/yJgBCQ+JHphh0d/Z1sqszMPDAhI6mVgq9J8d8XThBMAVIOnwIcYhFUAlcCyPi/ZG4KTcuP5zoiUZ541nFH7CiFErWzWjgM1A7aeq0hTWeA1DPvom3pCrQi2nbnf3CfA0aT6uNTKkTtXzIwqBRUifkslB020Dt0fs7SKgEsaZ4V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: duplicated locking and dispatch logic in
  ne_ioctl()
--

commit 5336b5505ca434ce23d399a4ef95317a52ff2591
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word

This commit adds the extensible NE_CREATE_VM2 ioctl accepting a launch
flags word alongside the returned slot_uid, rejecting any non-zero flags
with -NE_ERR_INVALID_FLAG_VALUE for now.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 3aa63c09434ed..9b0b31ab6214d 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -2750,7 +2760,44 @@ static long ne_ioctl(struct file *file, unsigned i=
nt cmd, unsigned long arg)
>  		if (ne_pci_dev) {
>  			rc =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
>  			if (!rc) {
> -				rc =3D ne_create_vm_ioctl(ne_pci_dev, slot_uid);
> +				rc =3D ne_create_vm_ioctl(ne_pci_dev, 0, slot_uid);
> +				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
> +			}
> +		}
> +
> +		up_read(&ne_devs.lock);
> +
> +		return rc;
> +	}
> +	}
> +
> +	/* Extensible Argument ioctls */
> +	switch (NE_EA_IOCTL(cmd)) {
> +	case NE_EA_IOCTL(NE_CREATE_VM2): {
> +		struct ne_create_vm_args args;
> +		struct ne_create_vm_args __user *uargs =3D (void __user *)arg;
> +		unsigned int usize =3D _IOC_SIZE(cmd);
> +		struct ne_pci_dev *ne_pci_dev;
> +		int rc;
> +
> +		if (usize < offsetofend(struct ne_create_vm_args, slot_uid))
> +			return -EINVAL;
> +
> +		rc =3D copy_struct_from_user(&args, sizeof(args), uargs, usize);
> +		if (rc)
> +			return rc;
> +
> +		rc =3D down_read_killable(&ne_devs.lock);
> +		if (rc)
> +			return rc;
> +
> +		rc =3D -ENODEV;
> +		ne_pci_dev =3D ne_devs.ne_pci_dev;
> +		if (ne_pci_dev) {
> +			rc =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
> +			if (!rc) {
> +				rc =3D ne_create_vm_ioctl(ne_pci_dev, args.flags,
> +							&uargs->slot_uid);
>  				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
>  			}
>  		}

[Severity: Low]
Can the locking and dispatch sequence for ne_devs.lock,
ne_pci_dev->enclaves_list_mutex, and ne_create_vm_ioctl() be shared
between NE_CREATE_VM and NE_CREATE_VM2 instead of duplicating it?  Moving
the device lookup and locking into a helper (or into ne_create_vm_ioctl()
itself) avoids keeping two copies in sync in ne_ioctl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D10

