Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0372E606A6A6
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 08:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZvhBqvu
Received: by kanga.kvack.org (Postfix)
	id AB4136B05E2; Fri, 11 Dec 2026 03:38:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A64A16B060A; Fri, 11 Dec 2026 03:38:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9536B6B0612; Fri, 11 Dec 2026 03:38:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 31D836B05E2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:38:35 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9673AA0A0B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:34 +0000 (UTC)
X-FDA: 85531050948.03.46B6BEA
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9AAB2C0017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pZvhBqvu;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796978312;
	b=T9cecC2smyaLHXmVmSaXQnih+lS35YvRzqVobLOcOTwbgN4FXsyDHnVj4xzJTVgoC4nE04
	fif/EvzHNy9PBnrHsMls70Iy32Ox6gUV3zYhW9AC/OONlR+ffwXS0J7Hjml79H+trMwNfa
	qjoWX3YB9ZuJz8QX28z+wWquhBKRkKc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796978312;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
	b=7XwneKXdJYF0u5cXo55XoT3Qfw9VwdmmiJX5UQHcr5sZ9UbX4rehHDePNEYIHujbBRR/rH
	hmbdnoMGJTnILandUEFKuKxMo0PP2zmtmgSDWDD0iM+GN+NZumFtOqZqjzZ8zvkyxrQnyb
	UJS4z7uiuOoqtXO3lqPs8f+rN1uhr8w=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pZvhBqvu;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57f0b8669c7so279685b6e.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:38:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978311; cv=none;
        d=google.com; s=arc-20260327;
        b=f24xnx8b6bjpbAYlXjEx204ORmfDwuGcOFdo/nRkVYRtGdrLyOyI+qZEUdixc/AxtX
         Noi6jGjuXY7QMmMVmL1uSL07S8ZVcNI8mYetEYnOFVU6rZw2/NX51fAsk4kso93x4Au/
         OwSsGaR4m4ulB6WZBehMmPxTrjbqlO8lF9UuVHKACfDuHw67gKWIAmZHt4iNldzZCk0z
         fgDSE7G4zq2ojNCm8UVG1ZpYyJEFwMhKYmQvhGSwDfhLS1rMSPzJ/rQwQUglSnWOC42T
         AxekZOsgQMiVrldBJ/F5/DCX77YousgrJMG1ThrNpl2U5JKlYkIe5WyvUzVONwiz8JcO
         PPpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        fh=4i8jHTbgrFi+Lm/25uF3iVhrbGB4UeCos80Z2lyyfr0=;
        b=p5nVPRTPzw0pz+vuV77/jDrygg4rLPcsrYwQWrArYb5ViBrIaPaJyuKOqF7P61rKM2
         HwzTqnQovNuBft9VUMoUAgfRmpXOWs3rc+c2JhpGkme3lqfCcgacRxnXvhcxxTivi9Ms
         mjXe1DXkJyh1W419jbf5OcrG3M3KBxTnT34NoxhxDs52Dr9PTKEOmsc9zITywXH7t+Tg
         pk7yaQSBjiO57nvwgw74vCt3fM+aay92qjE/4co8z4BTnFjcPbeT74sjF/tk9B21qNzO
         foT4pTNeZPbINLRvRuK9USztsaBcgHjeli4XCZkA0CAZ/OpMh73ltQEVp7DbYH36WzXK
         +xGA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978311; x=1797583111; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=pZvhBqvuMWIQTA41dU8Mt0vt/XX2uGcX0qDyNF6xdJUrPOSLPqy+WW/5PTDcvhGQ8b
         tSYeDA/AKn4NWJRdc+6slTZUPsVDhGQQ5DckTXER2t9hxm1pAmnWN8Nm6fwiF6L5dgnU
         JGysMfAybvESaZdR9erBn5MuiVEikCOpdJ+91maMxxGyrRLeCl+L/JyvH8rm0Dle07je
         CJu13ALUDVv2jH2dOQsxb7xvoYCvpAd0PYMkVRgaCOruesYdFT1tMn4Efqi5c8z6G2lW
         OX6LBpb5lVqx02T2j7x/BC/HXmca9/URZvDNT1T8sP/C1siTyolxN0II6wwJ308+/28E
         jkBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978311; x=1797583111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=X4vu18XTxKiAwBY7wJ8mVdm0sGcbAj2z6DDd6BYSzF81ULADKEcRiMG/cy6Jksif3x
         DztSIOF7U0oxu55BaRI71CKWheKOD/GkYX/iTZb6EJZM3Kgau22CSaXPUK0pv9DdQQOJ
         r+dftvFbwAFlScRkFagC3QyVbveTj8avsmXlxiV1ClTNtQyaziZPPfpB8RQ8815KjB/2
         xGNpPdItrIjbewaqZIFxp627Ykg0n+rAPPjQcFedTnTOv2SyEs7OWepL4z8ueFI/DAL1
         cMJyklIY+y+vJ2+SuK8av74oEKcopGgD/yrUSWR90HZhzkiZegOcPr4x+h+ufIw6w+I+
         d8rw==
X-Forwarded-Encrypted: i=1; AL+hErHFVX2EYXDPrS4vSJWXnl/ES7eMbXSYq4pm/PTRYcn2wcH4oTZHccBCVvEQkTWYREEG58wn5KFHQA==@kvack.org
X-Gm-Message-State: APuU4Z8pBE61GUZqBsQGE+WefIg8Vmiq4wHI/2pyAyR1joPgHV9E9Hpq
	SNyTutI54R4T5Aj7Zcb8HN7/kQvTjOFrjON0EHEl7mAml09fBoAGIlkRQ73SQ+vEoOTs84jRqrk
	SIj3i+0HwUIs764k/BSP2AUOES2qspiI=
X-Gm-Gg: AZFdTZdwWx3+LhNfnD8Ziu4ySYlbHKLOj5q4ntYOw82I9T0jmmThWCTNY1T2+PcZVqw
	LW3lFurvtW7kNVkIad5hX1xrFABVdS32RvBSqgoZ1pDF8no8s7waDsTVBJbG7H9RjI2eEOT2+uR
	0HeXfHedO6/RjIZlDn/OrB4N6i0IT8Owf5X+GZ+ZQwOc8BI33yOba4jeqAJah+neqE7tZP3sGnc
	C42mPnfOc3NrD4NCmAiwz6EQjTdCWq+zTH2YZy93k0R28MrSThFL0DVtOR3ffoO/h0eyMEtawb9
	T0vYpQP/v1iI3AAO/l1s1w+CgCyM0j3YW1ui5O+mGc4iB5tLBSz1+83RaqwF1hREE52dt5KJAy9
	4uJHap5YKlEJuoGSQtgIxSJtWXFwsni8MuAjmWSEXAZ3CScmSFf7/VimiZqKaXj9gyMxJbupsxd
	NcCbeZlXuWoM7nKThZj3tHLAtjJDa9
X-Received: by 2002:a05:6808:244e:b0:574:93c0:5ae7 with SMTP id
 5614622812f47-57fc6294617mr2267611b6e.12.1796978311450; Fri, 11 Dec 2026
 00:38:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org> <179687823067.2.17019287329055344427.b4-reply@b4>
 <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
In-Reply-To: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 19:38:20 +1100
X-Gm-Features: Aa3M54qRAwFXuwGwxyWlT_4tRyPzEJZ8DUqpeMJkRSvbA2223P_4kIaCEVUleGM
Message-ID: <CANOyQmEkp4eHFVmx_d_ErSWfsET-rQhjEkE+cjxpai9hwW3PrQ@mail.gmail.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB reservations
To: Omar Sandoval <osandov@osandov.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Ackerley Tng <ackerleytng@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Zhao Li <enderaoelyther@gmail.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
	sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev, 
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 9AAB2C0017
X-Stat-Signature: dn7c714grbjhb5m7kr1x7n53tcqe1efc
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796978312-282552
X-HE-Meta: U2FsdGVkX1/Io+GtVT2esSfbr6AKpf5v/yyGvX0rzdAJdHMCosCb0gbVdDlHHkfLc2BOQMabKDP9cVKyIRr9DztbnxWllob55hVYeSO+o8WFzDP1UO2wIm4088GqWG025DwaCDM9z0bcxZChHhV/elwSY0QGCEdlpPio5cHnFrN9KAkPUm9RSGCOduaEBh8PalC4NB7Tyo6jpE3tAUJoMM9jYM3MZfxEKRJPJt3gmfr0WMxKWkrCNJp//GKCGLgtIaBPcKidBT0DC382qel+b+q38iPU70gKVxwmSq6xBB4bCAtCb7NsUtFv0mWtn05SaEJYpiMIC0aqsicFYNO/s15/B0t5V5ZpQ6n2wLM2i1W1hrZuV7mMCH281p7Zwm6yfV6eSmk6wbRisJigzkSAzAnxUuai/JK014H5df+mejg0lMpO50DoTDNXo+EIc6u62+U3zAe8YO828DiHAkeM5+RIKupVMpCP/fl8sJ/+EKn7RdkKXjvUDEdSJ/Io4bC1CRWYW5vP1++GYVPp1Kc//TO1ApPa9RYIRcJoTh0pwrBS+jkOPk2pVUra0/M8diAtmSEHUYrmIZR0kFkkGQKY31jhAjKmhsBCZClphCGTShqgPqxzKRXdpki9ynzX5KymJKdOmgvOASEFg8FUphS6rEoc36LKWF8WANHc4k/HGUiOWyrhCF0vqC8CJNfU9M0q67NhHiMNQIm9a2xBmyxXV5XqLYvE0rQy2RaFNPAq8TN5458I2Zk7maF/a3OQ7vE6Seldyv3BjDoiDIqtH8VuDLdKuMnsPZSVTA8rM4FmNvZ4PCBFlLghek2yIR9YnKE5dLEfWmO0R+rIimIpEx6iUj/sm3HUGObcJgwL2XpUjX/TzHsKAvCtaVQu6MxVzk9zzFx4dGQCXiJtaoBCHXFrSZQPNRRjBUCbkY9KdFiHqRx9ZTx3Q8trcEMCXJeAmeFi1lHXX4tabVxY6dBRnG3
 FHWw1YXG
 BkFuPtaP+05obH0/D6W893/TzG/1xD+JUxCUpky12IB81pReP1OhqxmTXUZ6voKWlyWIahsrEila2g7rbTmdaswHfuvXaqc9ds7wGkGsaAJbCdgvOzH6ZPaiJ87VHdgaxbUNPcffOiSulAQ4esT8gqB8ipGbCcUcLJf5X1wAfBMTAy5+IV0juBc4q43bXGvMXizcMbZ/inTF4XZA3fYh8dqzggo4nMqbzQ2NpXANdYoN3dmiqp0uZAMVLHpaTu3oAlxS70CLBNWpVrUU8lpRMy8fh06yMjaARnnf3gRJrpdfKhwvKGTUJRWXP5DlRsf3BCakzWyna8zrXNevlF6uDq8mLh4GtKdHfWY5z9HNhsyyAjd0Q/A/3zvSExONLXQpp0GCq08GiGYdJKWE35m7IBigTthg9pGNHsV9v6nDHhubu/0OCQjlDKEo9E+sFm1Sb2r/4VGbeHMJUXXqYRbCqIFZiu86NQrQVii/G+CXFCti87p8wV9aN+vkZi8Lh/5NZFheMYSbar6VmFctjMf1rKPHvjqbmInX7d4YFYklea2eNpcraP5oqSOvStxRb/JzXCw6MRlzCeaXZuEmh1Vj6yyq62lSEFnnaQohikgFcKD/7NOVpQpL7nlx1yR1B/3iTwU+EjrnmmpZrjU/eudqUjsJlte0Ive0Q83OgQdhvgAPddrEtkmfZw9o0UlhI9iBEXd3r0FXvJyvIzNWmZ5816Cqs//ZL3xazoqYLrgFGLykY3A1V+kDOUBbvNQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Omar,

On Fri, Dec 11, 2026 at 5:02=E2=80=AFPM Omar Sandoval <osandov@osandov.com>=
 wrote:

> The bar for drgn's contrib directory is "it is relevant to drgn" and "it
> has a short comment describing what it is, plus the mandatory
> copyright/license stuff". So the considerations about how widely
> applicable a script is aren't necessary there.

Thanks. Then maybe later I will send it to the drgn's contrib.

Thanks,
Aveline

