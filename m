Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B6F7606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 02:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astolfo.dev header.i=@astolfo.dev header.a=rsa-sha256 header.s=fm1 header.b=Lrs4BVFy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YoNjW2+A
Received: by kanga.kvack.org (Postfix)
	id 5F4A66B05B0; Tue, 29 Dec 2026 21:20:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A5EF6B05B1; Tue, 29 Dec 2026 21:20:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 494126B05B2; Tue, 29 Dec 2026 21:20:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1EBAF6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:20:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7B87B1A0A94
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:20:02 +0000 (UTC)
X-FDA: 85599044244.20.77BE555
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0747F20005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:19:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=astolfo.dev header.s=fm1 header.b=Lrs4BVFy;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="Y oNjW2+";
	spf=pass (imf03.hostedemail.com: domain of git@astolfo.dev designates 202.12.124.156 as permitted sender) smtp.mailfrom=git@astolfo.dev;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798597200;
	b=UDCtjDYPRpZw2ojEQjtg07pzJnFcD9bUU1qpVE5f0znIQ8ENOL8EAKRUeZ4W+mZTVMiU2n
	8WgZmRMZ9Pur9JL9S2SgDf3OsI/KbhXw1vI218slygO0urrJhSFIdpEf6WnkMn7A7/i0uE
	h7RlpRov/TvA02jCueYHYBFul+vDxtY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798597200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=;
	b=b6dWwncOkhUk9ByLHccvVRajyfWUvuJ8AuEHZD8hZohGznoBMJzB+byyd4xet4v/Edgn4v
	rm3aCvJkywMXx7rW8oJGbhYPXFWYc8rltEjOLOM4tGwKPNuMT5Pp+sx6AjYTO1dm1/HEF2
	FHx43FgIviTs1S/llKmABJVzk62Fwfg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=astolfo.dev header.s=fm1 header.b=Lrs4BVFy;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="Y oNjW2+";
	spf=pass (imf03.hostedemail.com: domain of git@astolfo.dev designates 202.12.124.156 as permitted sender) smtp.mailfrom=git@astolfo.dev;
	dmarc=none
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 737977A0157
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:19:58 -0500 (EST)
Received: from phl-imap-17 ([10.202.2.105])
  by phl-compute-04.internal (MEProxy); Tue, 29 Dec 2026 21:19:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astolfo.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798597197;
	 x=1798683597; bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=; b=
	Lrs4BVFywXFWNIMqXtzU35cfhxPCc+WtZdrEf1dB25sAsBERefVXuofRqgElNPNM
	eDrcCpRC9BddzhI1iT/v/5mPKL1ePaukHnn//EVZKKusW0jzMqO/UrAeiVhyBOdc
	evwMYkXmd4wl6VoilMrs7oa3i3a6ZGEn1W+SW80Qf5RAj4AePBZPCi5U/bIZEo35
	Lvpz/CkRXdMLW9dXANO2+XV+HeHEHG+xsKqoC2Q03ZKC9aZHuqADlSBOxbcMUOO8
	KJNcRvzFIgpMoubneyaXS445dbvCliHFhyWuv9nct1XDKFtN8cg2a07Lw6XiF7FX
	wruthBV1F+M7sYImkaoiMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798597197; x=
	1798683597; bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=; b=Y
	oNjW2+AYRyYf31w5vyH9mNKvQOABQLbip7prSkghQ8Do25KHlrY78McIscCAmexT
	WsJ9tc+c9vfRhNC5u2bftPPDXp9ewvoobEH85F6Avy6D7kyHqCNgOmCkpra+JL6D
	2TCE7irV+BOlddyxTMDKfyJys7Bm8YgWI5wgIMpFUcGC7yMzXBrVRv1PB7yNLLIZ
	gaeh3Z8v7lgYLsoKxbjgRNMFgu+xPzUqI4LCcyzg15NVstiioWolkgrBtQt+Smrt
	yAW3gaBUY/Im+s0QUJXMVfEVTDkkd9c/afdCn0Vg8ubGwRiL+EVpzBEr4tdcAb/5
	qvMDnGs+N2b4JQTT0ac3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astolfo.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798597197; d=astolfo.dev;
	mf=PGdpdEBhc3RvbGZvLmRldj4=; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm1:rsa-sha256:BPyR3KsfLVpXIkG5VRB88DCXWusBHOJatJOzZ5Lw4b/WQPG
	3OV2ePBjTNX1MMEImInaX41p6J8B1N0gVF3hw6WmbFgan+KNLwCrAqkIrB0wZANL
	fY9bkHz7lx9csutv0XH8eh2pJA46eIyiQYUFpTAS+ld2N+pz1iIcbsRvYZKfdz48
	8mVU+PTxEH4sWdzbRCFXkbRNr/Kt1ghvo2ckYNDEbmT2Y6JI6qd9MwBK6T56CX7o
	PHg6AYBwEFwhpTmkQ8S99MyZWDGt/nygUksxyR28T00cISt8hoUfbheirHq5jmfC
	ZSkcJP3Jisjd3vmcdZJ/Yew4diRW38FmIlrXIUA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SWEvHsF9uUV5MVVI471vnyj8ykzm//WO96PHD9+YGKs=:zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=;
X-ME-Sender: <xms:TGo0a92J0O7kYUO6aAMaQIpoRbavJDuy8Qk7qhDlFNs9lAJLZYfz9w>
    <xme:TGo0a-4U8qMm3pAivlCdNXMqhr-Eb5ENHIjdHIj4E60KTBUxpES9SNNdJLP609sBT
    yc9mvOZCk5474twzcoESZR7lWDozD6xVdXb0RV_rV2Os8LQg7fJ5xnO>
X-ME-Proxy-Cause: dmFkZTFS5CWRz2Y0ZROTSOjaaInQ1hyVnGYo8QFUmM3yUX5KsC8bmL/iGh4hk5CLkgZ2Qk
    DlvKJ1XEmJX8NiJwPHv6dbOKNeX4MUPjw9AW7FrxfyO2DU1L3yyZoQQ8/5jwOOrsoUiJLD
    a2GNPI9RXbM7mqrj5SZ+ybwSte/qFWjUBLHD/aFtBLL5vYu3jUw0faEB2sbdWJ1y2xXVt3
    QkHofyEW/V/S5JiV1kG62x/OZthXzOiUNHYodtA3l2UY7R2f8/Lg1cq4StnN3aY3/lLe4y
    lAZBovXS0u9fd8KngmIsGXkBJZVmkZOQi0H3+ciKwpEOU+qcP8FXLT9APwSCC6Sm4y2+df
    tN0xB1M++I17RJyLUNs9z2hb3PSLVrMfB0WhnBY5zhohkTx4czR+ogFilKObVoOUcQrAWb
    JbyYxL9lUJf2HXxVbc6b5ICZFSbiRwdYgzw77h+34eVoAngNt5KXQCGRwVqkEqvbw9RStv
    THgQ+vtyIBNlN8vYXMSGIc8hvmu6Utz15MJk9UdXZ8eTxUIImyteBwYvIkum6QCPTpfgd9
    bpjgmf5t3FJ4q1UZOXiXl4GBMtZIr2s9dP5ovmYEBi2a3HFS2zfLwjgQ8Ww3GtYcTtZ12j
    YQGqdz9IMNTYrmU4O8UR8pwKxVuTLCO+ZnCgl9WkYuJ+INwr1KHm2IBL3VeQ
X-ME-Proxy: <xmx:TGo0a08kAYWLeCHEEJIN9dTw5yzg6Q1MmEcpRPjkog5PlWVyQdHraw>
    <xmx:TGo0a4jaIGAzWMEwOX2hlb2FjNpkHxK_wTra-08rBPBbxYOE05YA1A>
    <xmx:TGo0a1Z1BKAh02A-8xU-4GawBaYAoI9-UX1KD8ve3WcY3Y_I5AwV3A>
    <xmx:TGo0a992RxVROOzNw-WhGn5zEdS5XfdNL-M2poGZ32LGM6QInt6d_g>
    <xmx:TWo0a5hDkwIA7kvX3qxDBScICs-5uzN38baqEZsXOELHbx7gy-h9rDuh>
Feedback-ID: i353e4863:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B4454C40071; Tue, 29 Dec 2026 21:19:56 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:19:36 -0500
From: Astolfo <git@astolfo.dev>
To: "Harry Yoo" <harry@kernel.org>
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>,
 vbabka@kernel.org, hannes@cmpxchg.org, nat@pixelcluster.dev,
 arunpravin.paneerselvam@amd.com, corbet@lwn.net,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Message-Id: <0417d141-c815-4265-be90-ccb4cc541c9f@app.fastmail.com>
In-Reply-To: <azOcmZFU3T1QxeIC@kernel.org>
References: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
 <azOcmZFU3T1QxeIC@kernel.org>
Subject: Re: [RFC PATCH] mm: include shrinkable GPU pool pages in MemAvailable
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cquqrg98gbujghcrobwf9d36ir6xsiwx
X-Rspam-User:
X-Rspamd-Queue-Id: 0747F20005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798597199-374949
X-HE-Meta: U2FsdGVkX1+z+aoBhjMQeOq6TJ202D9RoVDzHZGwY6IH9QroRvzfuJFJqoP8GVz5tbLngmXGeikjsmjhnyzKcQMl3LMtjVGu8CD1xLX/udpmaPFFAGv6xX/1336KkazryhZ8gSvyc9aiSJyBFW+BrpFnAkDqidGJKS8x44P95t8JQt+6tiRwiu3nbJs4ThnyZjpIIfbHGqo7YivjsDza1txWkjw1d+Mp3/iYY7BbIZYCm7LadZtwCp+P5ZPBAlivSlWsMwBs2EAQ+CJdMsvkxsCIeiJ3l9TB99MVOAGg+PeLDUeVGlzWxDdSz5xeBK+dMj3Pkx3+0FL0RbtVhxiXKHJ9LvUv3QvSoLAJjN1LW0daZkNz7au0mDx/kW8rj8IhMPFFGQNLdRZNmUXnWe/dRNYHWzOBpVA3eOuddOB39EFf0lX1f4a9hiv3ucDbYtWom0AeVTwR70KYBKw2z3XkKn0n23ddpLbee9y9AVh3TSIcLf5E16egRJ9KGm86kEvimlxK4D4znTs2oRllIAr6CWma1uN+Dz5po8MOS6oXZw7nktl7kcbg8u1le5jLs0Pc6D4Z5B7HkBeiAmE8oLMU7PH6gN8wQYCRI4ocf+zMZx0i7n5DX0goauhwCRpJgnGgJyOWceJ9IEE8EMmQouM+yH9tZffhGlg8HxWDMbTz+1by3s5l3PHMRjZAtZ9voqt2V5akh7X3hfaM8St4hduPbIKYp61MGsLVgEMOmXM+A9qLt1LYZvoCv1ucsEn483hHe8tjHH44nS5Og5+s4Xd7a1aCvFWcooPtT9UkEhUPTMrZOY1lzfrSQoz5xoJ3sGaZen2O1Bycy5OkeEsdosR/fxN7hMJ5G28oQQZV1lt0BQKbZbIhx9q3XkzMF6YuyRRkwElDg/OlO0zH3v8v+oywRUPbBZ3t4+ABxrsv1MIj5V83F8M4CIVxNkv3JI2OCpfVGhKI/NqrofwhJYumyf+
 jJ3IEUHU
 1dVyR0PJr/5s9a100tPOvdGPfvQAaRmJhZXGJVgm861WqrGm1DLU7nzV+P0s1j3Qa4UWEbe66VVGxGRXBHL7fm/b3Nwy2O+wi+BmUsdEVZ7kpuEx4dIAiZXD90x+eDjcVi0H2DrkaCR4zQi9A9GczKlm4Q5uFWY9Ab/iop1aG57kbVgkFuvNx+DQljOzPRi3J3j1IVQ3rGsfJi7uERIk5UGcFIli4e0Q36tOBO14TkvYmn3Jpld5uzy/W+l2CRjTu+ju/Ds5KVokEDg0B34NMu/e+Z11OKrC5e23u9kc9ACocKU2tftW5DVq0RrvHzdhxgr59bUSjPQuSOhCfPZFHWOAz/r1GS3TZkgQ0xk06AISfao+9HmU92FrFqHUkYbicdO6S6lHD1xpp7OLwRqyE7TqPgceQBOIzoKct
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:15:11PM +0000, Harry Yoo wrote:
> You cannot contribute to the Linux kernel as an anime character.
> Please provide your real identity (as mentioned in the process
> documentation).

Thank you for your response. I believe you may be referring to an
earlier version of the submission guidelines.

The explicit requirement to use real names was removed by Linus
Torvalds in February 2023, in commit d4563201f33a [1].

In particular, Linus explains that "we've
always accepted nicknames".

The current documentation only requires "a known identity".

Astolfo is my persistent online identity, which I use for my
development work. The domain associated with my email address,
astolfo.dev, has been registered since August 26, 2020, as can
be verified through WHOIS. You can also find me under this
identity on GitHub and GitLab.

Accepting contributions under established pseudonyms is an
existing practice in the Linux kernel community, with examples
including Asahi Lina [2] and lollipopkit [3].

Is there an additional requirement that I have overlooked?

Thank you, and happy holidays!

Best regards,
Astolfo

[1] https://github.com/torvalds/linux/commit/d4563201f33a022fc0353033d9dfeb1606a88330
[2] https://github.com/torvalds/linux/commit/80df573af9ef3aa63e1bacb6e17d57a7cd69afe2
[3] https://github.com/torvalds/linux/commit/3a3d93070c5ec8b8049d57025987ba313420bda9

