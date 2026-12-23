Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FEBF606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aH2fFSNH
Received: by kanga.kvack.org (Postfix)
	id 427EA6B05B8; Tue, 22 Dec 2026 22:22:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FF3F6B05B9; Tue, 22 Dec 2026 22:22:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EF206B05BA; Tue, 22 Dec 2026 22:22:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 06F126B05B8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F25D680568
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
X-FDA: 85573798800.16.740395D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 59766100010
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:59 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aH2fFSNH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996119;
	b=PVZBieq1VUUiGRgZaIHZRNukd2h8xm2I2wtGr/m7ShGvGV2grGuYg5qFTvqOvtyek2Dkh6
	PDteP/W2j+W2/3FGe2aiWZTa7r8zl7n+PFP9kycjb7cBH0X9T/M03qZPnuDMVUm80liyp5
	pUdpZOWQKX3tT+epZJmM9j4FlTIuPUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996119;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fS9QQAM5+4EF5mdtUQ1JKsf/h0av7+JTrIgh2QiLec4=;
	b=X3i5a5kha927GOgPvcHMv3SU8gC63dHsZ+kt7zVV4MA6BY5C9O6k1sVfB2QCqh242ghYFf
	XwHD5r3wJVVuOR34535O+wn4L1u1yEhmzUKMROnGWsYlzmJHIn19oa8U8Ievr9cPunA8qj
	NWMdfbPwgVkPA9+TfzSPf5DHNNOJ9yU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aH2fFSNH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7F8F6062E;
	Wed, 23 Dec 2026 03:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BF541F000D9;
	Wed, 23 Dec 2026 03:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996118;
	bh=fS9QQAM5+4EF5mdtUQ1JKsf/h0av7+JTrIgh2QiLec4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aH2fFSNHpqp+3xP+D/FYyx9aMeAxQYmEA2lnZ20dTmtXS4ZLRbqVcjq/PoPGTQKhY
	 Hv3R6mAnmy606P084fbHBqd9z0U0BvzWlAlwDNzGdUBknJRHTjnCp9hnzyRhcbdNrn
	 b1LHFugALWRuFULx3Do3oJuoe4UnDYTP+GQTPhcU96r3w8+7vxFZI9eTIESeROS+KC
	 yJL7KAXcqg5byjushbQCJLGsRy7VBJCStC9P4o3ravtoR8jv/VQYjJLzN1NcaHiop0
	 vVrTiu0LO9VJbyeMmuueMKgdDWEftds7ksTs5pInHN8f+JwO9jq4GxX8mXls/n3Vat
	 XyqBnJYgrmnlw==
Message-ID: <sashiko-outbox-285351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/45] maple_tree: Ensure entire maple_metadata clearing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-14-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-14-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:58 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kcofu5zy7fcwn598nbgwwf58zza3twqa
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 59766100010
X-HE-Tag: 1797996119-916123
X-HE-Meta: U2FsdGVkX1/YTKt/7MLs38zMkEgUWhzlOr8E9rEGeGnn8xwjJ2hbNYx7tbnFUd+AzRmJqTHfYrGxiwdoPFFsCbyyTXy9fjve8ivZ+Tcvk2RrQV2/WmIMPYFOFUT14VBEVQRXesof1DOmcDEtVl8uZp4r0uGciBmmM0+Wp4JQfjN/2JMrmM84q7QOOM4XhGUEtulDEzyUDEarjCbvm/0hyv2aF2iTuCaxMGOV1Rj7CQM3vW8iXSuA0JvxD6UnR2lGcg3TOKQbz1/mb6Rs/Gtmz5tz+L1QetskfdHBvN33ylP5/tIsXxHJ+dmT3RTplOXLKMHE3oWner2/T7KavEyrh1GkIvAzR2QYa/WqfZCsJJL8nyd94GqmAD1YCiuSLt24mrqEt1YPpxKUmL8NwBep4TA0uwruk0FxjZTOWlPPpXSGQaiNzigMommXM2i3DlLavjdnyS8sO8nuAXoXfI/n/uvlEpVh5ThrVG9zYRRAF8SizR9ok0ClaT0upLOFXngvePu1avFaj9wNhDVGO79nucYVlBRoVO4RGFKhNszQie4UQVr3L5wjBFbYZ8LfUc9OfO9ytfgYuTJsooGnoZzWS1DH0DuP/RXgwhd6b0egQ8O5zhek/f6y/vAH+ZbziskhkKkkf2ppNdJL4mzUpzj/YpmCRuUmW0eT+KjCNy7YLLLeQrcqKlTcbpeRCE+8JibD6Y358x+nnjV9flf2QrZBbA363XlOh29wc00VCfrAhPYiVjVMB5OkmrycnqXjwH/0jvWo+hu9qiWvGPoHq3b+gfsoXoftcZ154UKFbRVVV/cBl/CZOt8d11vMbtMSrmr+dPMtmCCjV667bKHupvhCRNw2JyewJKP/mpCnY2VyQ8m27tBeRoeSz8klBKHqZuF6YE33i/RaczL1Js2WrQKQ7DIlBq8v4E567DbE9EiZd2X46WIwFfLk3vRUFzV3aAjWDbG6plvUTe4dEX5BKhX
 gCZ5AlSC
 fHb0w+HJDEqZEOX7i81iPg+sa5diy4XlbTCbZNKN3H0kkkxF3I/+1V8+WUdJ/9y23CZlED4whVtQocuFWzLuGNMuevaG+gdKG9FdoGezVhwbbVkubdqlU6GeVhNNsiNCztPzHKNZgTpQmw9ZTYO7YNpF6Ps3r2V1l61YX0QF5G3RgtJmx9agSfZLOhjaoU6AaQRcZl5yDPVgYeSk4w63vB69imV1wtipg0eibngAE2rVVjOhZn2ULlIOACNMmxuZCJ4u5CDmNAvYOt//hq6JOesgMBQJcF1sPr7mep0IvPPNVqGXJmSfnMpkDTMQEjPJcB/qobn2TJD//nEocIOJPQWkKZiRPicPhzHBt3mnD+08ffLHp1l+YJ2GTIBZo8vKAap6eXNeYKSzyTJn0ZIL970STFZ5XIizd79/X+lMitMR9G7pPK6KC2txGpulmYcy6C7T15hbsjcY0/gUe2HH030+P/dVTUYuAL+xE3HHg3rBYmYGm3/QkQIL04KbM5/qkUaQhNj4pU7oFQFsiz7I546OYyam4Q5EmSjKbA/fW6bbRjx6hqBns3GRX/0wAmU7zQCN2t+VpFhh/vbNqA4eqQ6FOdpGeFM05nWLBfrsl5ekr27xBhHvH1yka9cLpCMVjIUO/dOY8GFBSZBzFfyNlKhP8E6gJcOi6I0Kt1P7/hzc1hio18k/1kM4ES0G+2lS0SPFw7kEoJXBrFfCsAhsGhyivg5nrOOMOS7cYP8WCqWruZzoMSrT9+9n6GvjciRQEhSZ2jNQ4WQvXx1WsPTtl5Y5s/08vpC/4CKwRmCq8xS9MOzHO/L5l4ejzI8X4FmREY5tjF9h3O5g9fRrGhQlgZIbNGXJQT4R3ReH6PpnCGOJ0ExS/Qu2iRms48FPDJagEoRSd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] maple_tree: commit message inaccurately claims metadata is
  cleared on clear
- [Low] maple_tree: missing Fixes tag for 88f87f881240 in commit message
--

commit 9e05f0ee6f7f9f10e3ec2e7dcf02a361281a2722
Author: Liam R. Howlett (Google) <liam@infradead.org>

> maple_tree: Ensure entire maple_metadata clearing
>
> Avoid any unused area in the metadata from leaving uninitialised data in
> the tree by implicitly clearing it on set and clear.

[Severity: Low]
Is "on set and clear" accurate here?  This patch only modifies
ma_set_meta(), and there is no metadata clear helper left in
lib/maple_tree.c since mt_clear_meta() was removed in commit
baed735a956f ("maple_tree: fix maple_range_64 crashes in RCU mode").

> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
This fixes uninitialized stack bytes left in the final metadata slot when
non-RCU mas_wr_node_store() skips clearing it for new_end =3D=3D node_slots=
 - 2.
Should this include:

  Fixes: 88f87f881240 ("maple_tree: optimise mas_wr_node_store() when not i=
n rcu mode")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D13

