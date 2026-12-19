Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7595606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 08:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3/k1LGR
Received: by kanga.kvack.org (Postfix)
	id 8A6D06B05B1; Sat, 19 Dec 2026 03:24:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 857F76B05B2; Sat, 19 Dec 2026 03:24:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76EFE6B05B5; Sat, 19 Dec 2026 03:24:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 55DAA6B05B1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 03:24:19 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 50CE980BF8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:24:17 +0000 (UTC)
X-FDA: 85560045354.15.2B26677
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id A3AC9A000B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:24:15 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e3/k1LGR";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797668655;
	b=xUQTWduB7OM46DtL7HuXpvjKRQvMhXf0wlGYlzB/9acnIpYBkICwLDoYH0EF0ecv70w6YR
	OXRB8ae24O/CkCVB6jaAQzm7cHcejM8rgj0cbyKcpHASkEqtue7222dWpAQlIyrXLRXy++
	v03OOWIqIa71U+7eR5UUn565SIWE1CM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797668655;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9pbDnB8fhEtWsgIC9L6OhJCVTmpdWCCrzM43wN3APOw=;
	b=wkQpRFG2pJ1vgSVhn30NasScEIsfTqZLDPda10Y7HMfpMDxYbfW2gqEfvT4kuMjAh8ggug
	yHlf0i6AtVp1DGEkXIrDIkZvc+bzvo+ils8mwkY/aOsjCfFjMrc7eqnnttyBd6ye+Rw7ef
	dE/5RwzfkPFtr2eXi8JdcfkuudsR6NA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e3/k1LGR";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A51460D2F;
	Sat, 19 Dec 2026 08:24:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2611F000D9;
	Sat, 19 Dec 2026 08:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668654;
	bh=9pbDnB8fhEtWsgIC9L6OhJCVTmpdWCCrzM43wN3APOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e3/k1LGRoJR04ZI0U23237IQK/DRgwa5jdQQvWZ+I4HdFjB1LHs++lVirfob7jJxf
	 RbqAhbuux9dTNDnzDk6OffLZfsQgGF3bXPkOZc0qj2A4bxFda+fobJy3/D4uNb7Ri7
	 qltxTfrtjMBbETCoaiwqOiKdcQh0FOjAM8UuB4fEce6DTNWpmUPhw7JZE4xVlmLtXt
	 z+NcYdDpkwq/fJjijVCyfNOjGnUeDC1op3/aog67Y9f3gGGB/vp5SzO2qNf+KanjCH
	 9xWVyNIFE7ExDuxYs9Tzyb+7s58T6C788f1kpQv+GgY1X+xg/LbYl3seY9t4ZwfEgw
	 gSxVQ95wSo7UA==
Message-ID: <sashiko-outbox-279228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: gadget: f_fs: defer mm teardown during AIO
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Thomas Pampackal" <jeff.pampackal@oss.qualcomm.com>, gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org, peterz@infradead.org, prostitisgabriel@gmail.com
In-Reply-To: <20261218082340.3402819-3-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
 <20261218082340.3402819-3-jeff.pampackal@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 08:24:13 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A3AC9A000B
X-Rspam-User:
X-Stat-Signature: bhk74yjcjxhpzsmeht1abpuf4a4jgyni
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797668655-795114
X-HE-Meta: U2FsdGVkX1/7xzd8INoJ66bTGCc/B6vO2fMY0DIB44OUc52Bb0ulnjLXHozpUQvUh1jJey/WTiAPVBVag8yRDn3OkyyFdXPMe2z8vhJ6T96SAeNFOptU5lYey0Go/1pO85infN44SXKzbId4N21VIbSQhZR/Hl6e4HyrpnKogyBPFpiwbabOAFQ+hi2pOMBAIiIGpzEZM8NMvvncR75lBtowul8NatF3iALRQOjbzrmCTfpQj6n2WCTR8N0BT5RB4QAU4x15m1yrPSG8QAkVvGaJqs24OgNVehZ3kPkASS0nT30Yv0dzRviNVeRexnjhn0JSlsF7CzJ4gG9C8BSc9FbftEG02wC8InQZ/nmh/KLgZKpUkJPvV/pp4My79FDHfzFRbtl/ROZFCNANlEKIsXtbluI+5w3iTme3jo01Blm9Wva14XQbQejooOmGoIC1JuzsOYo8bdTUGw4ElbZopvbZacCeVmBaqLuV7Sykrx7lE3NJKumNsRPL0MxjIc0Guq5qosttcq1eT5XOlVmJ7tWa+8FDO1Wdo3ix7s1cGmEpVxrT8MZBKUZ8nzXOMUd5fxitZRxnXmHQP/hBlPCMzZCFA9PWp/8IbU8fq2xySdVTS/6YXvMQytx6Zm6aLAVQzKscH4dI+YpFWlEd182oG4EswdO1a/lXYUA/ugo8kHRtIh5yIGitbENmJFrY9RI4n9YhhmYSYX1hJqBw7ch2gKN+N4ryQqkD70xYyTMay199bX7U8oEStLqrX10kJy3GEOSiOEGwU67qkBsNo6Qz1+JwMDcDk6DVJ16AtDCYH0S1GJTabXVBgUayeXrvRWABOEa3Tsb76RPvTwlJNrX1zj7erOrM+/w35MQTvZY01hLAswl7ClVBYF7BzKaOS64FxXszrNAuEqoXFVXIZ9aD6iM0ld90K4wdCzLCC46/22Ic+RpXDsBv5ciYAO/L4Sol3N4kl00qzauc9N5CtLG
 9GwJT95V
 qxaTflainVZb5A7QNNMGHZJCkE/UbdvY3RgVIAR1f3KnK8yxmKELD7RHDfIDq4ELUW+IoxLmnTtM8srGoPg9z8vGNwrjtlHivn+u2tRx8MpR1d/7Y/2r4WP4oY6zObq5GxfwPlxEdD70sIh5tCHk2rsW/LwCQ0t0GmeyTvPxe6v8j5MRrfRu9aw5rW0gvwPFQ6q9fup25sqoP5/PIsrr4Kj02sqf9A5W6yLkmg4bRK0EcCpmkwOC/8hDQ62ogXsDiolGdLQiovwlES1ut/JpheJnR/KW7W2T/LSi3kGyclbTCuLWXk6IjN63mE2v2XSFUa3NshUIwBmfJ9h/aVaCqHGfdmHn7RjeiuZaVxkmqaSMCXFsamYZu9M/oVCRZ5n+BkspPaRNqKe6aexRxpIcYjX4/T4wsD8cinRMONLjygH4NsHRqFEjQaKAalAR9jWQ8wUms3qqadKIQ1EHlMr5/xW2Up7+Mpk9BZohlfOREDa/aRbZtVA2pgBbARCxdxuQq7vNS7I8bxVF9bYXYCPJkv4cETHTJMuLlMFoHh1klNqUwctxcBaIF6TQZj+YtLZBdHnQCtqzhk26UxHBR3etSkNqyRzqS6K/xhGtBn4haV01IDzkyZGgj10oKet01CW4WhbD/0dNG2H3Qv4EiOsHJQH3FqY6FW+fqJwjURJJzhkadPwunS6c4e24Ldi5pljbZ/LS0UH78wcAJRzpbcdmL8BF98MdgRe39kWmwZjDUu7vnE7apB9Y82q2QbVU2i1aicr++11KwWYkaWZJyle7zUNi/hNhIx0X40k2N6LI8SFdSjeJk+La0AxN9aG86WSqo7FURtuA2tehqxehddc9+5DJ6NA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_fs: stable backport missing NOMMU mmput_async()
  prerequisite
--

commit a8478b6854dc75b1ccaf00cf91b6838773eca573
Author: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>

> usb: gadget: f_fs: defer mm teardown during AIO completion
>
> FunctionFS AIO completion may release the last active mm
> reference from ffs_user_copy_worker().
>
> Synchronous mmput() can enter exit_aio() and wait for
> outstanding AIO completion work, potentially blocking
> the ordered FunctionFS workqueue during gadget teardown.
>
> Use mmput_async() to defer final mm teardown outside the
> FunctionFS completion worker.
>
> This patch depends on the preceding mmput_async() NOMMU
> compatibility change.
>
> Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>

[Severity: Low]
Will stable backports of this patch break CONFIG_MMU=3Dn builds?

This commit carries Cc: stable@vger.kernel.org, while the preceding
commit "mm: make mmput_async() available without MMU" does not.  Since
CONFIG_USB_F_FS does not depend on CONFIG_MMU, backporting this patch
alone will break CONFIG_MMU=3Dn builds because mmput_async() is absent.

Marking commit "mm: make mmput_async() available without MMU" with
Cc: stable@vger.kernel.org (or annotating it on the Cc: stable trailer
here) would ensure both patches are picked up together.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082340.3402=
819-1-jeff.pampackal@oss.qualcomm.com?part=3D2

