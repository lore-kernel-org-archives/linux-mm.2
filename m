Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE711606A688
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6G1eg70
Received: by kanga.kvack.org (Postfix)
	id 9F1E66B05B0; Wed, 30 Dec 2026 03:08:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A3A86B05B1; Wed, 30 Dec 2026 03:08:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B8526B05B4; Wed, 30 Dec 2026 03:08:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 681626B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:08:34 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CB0BB40B29
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:08:33 +0000 (UTC)
X-FDA: 85599922506.13.DA0CD2D
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1BCEB80003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:08:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=R6G1eg70;
	spf=pass (imf02.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798618112;
	b=3LtCDZ9EO4XXoxgWv9HOIGd7zYcwjVLhEh9bx1j1R0XcIu7ZmGyslXOo206pw0wXqFgarN
	D9bikEW7K4/MYu8B9aKreg8RXALOqJ+/gpZWkUDQz9T1lHdrHdFEg45eAp5fH4tIJqmgcA
	0dOhgOwH8ZP0nHzTt6tNEK1pzcj6koA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798618112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
	b=7JRbxvVpmLGDvtfXCv4WPMBQJF4JLXZ3YrNrgg9EAORDZgOObA6gQ+njEHHHpY43L/7TtQ
	5uXi4hrH9zY4oe/ijTb4Hd9mjxHmF6bwFAI6gaxZ3RhUMPn4iI3yqoVoIO8yFTPHu3ad/K
	5+vnSfNAMs4sVGmk/PFgUbJNwnIRoBw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=R6G1eg70;
	spf=pass (imf02.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so59021535e9.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618110; x=1799222910; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
        b=R6G1eg709prVfxfyMylo80iZOIanXj3o/EMkYLMaeurO8T0EHGQ/EUJ6qfgDBITkoX
         yOekHKPL1k4o0t3u69r/VlDgO003VLqoeYmHsiiU0WFFudEgRtO2wXhOoGkty/6tD4sI
         Hq2LzDxpUG8Qx9zllgInIhv34uL/cnzu4c/qEPai+JBi4460Qu3UulCrHXxsIc1jfRNX
         7aT3I2qRxPC3DATfB1oJIvGwlFC+nderP1XfpxQfa/TXMt9Ycb/DYX6dGzZutjTTqAPE
         TtpZ/GnISyu+PSX1TcLNxTc//BsbPxEq6Ajp3KRd+bWp7Nw1XHuQD7a94F+CgTAdc71u
         Ph3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618110; x=1799222910;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
        b=zTNFcW26Nnqln558yJcnQEldu94oqLfl4ATU9I5UEA0wHV++YUIDezGR2wMBjzd4eK
         kTkk2PE44ARGUHVyd9jmwnsWgFD/Yacc/kGeb7GZS9utFJE9xIX8JqVf9UF1gSMPOjiH
         0jUDBGtISdi9r9D0/dmVxQNsrv4oNYE3NB/XtoJB58phJIR3MI07FHGnP/MMOmBAWHnn
         dSFcxID3SFoFiVn4+c8aH2SCAbU1bK6JmoLPsYDN8A7xKI8JRk7/r2r/85OHI3a+uDIE
         PXKzAFdozEmb8WupmEiM2pJKXU6qRVHkGbIka8gJd6suJ54knZta+0CKIF/U0G5rTXF5
         qwXg==
X-Forwarded-Encrypted: i=1; AL+hErFG3fx8z7PTe0jwPzDag51FIi20Mt4nNYDDzG9SEZhdI0Mfa1KBoQtZMMxiq6MIWMnshJMkdP3bjQ==@kvack.org
X-Gm-Message-State: AB4q+uHzpjEmMi3C5UX5GzKxKLPRLpV4JVq/HxhHAG3Ip8jXwSbX6UPD
	dlWgeHUsdr+KeexH7nhx2g8fooUEYPuezc81G4X6ljQWlaYfNJdhhvJN
X-Gm-Gg: AZFdTZeePErvzwvaJsIkyNQAbzouTB3b8Ln6fQy2QGiEEQEJ4D8THE3o3ajMwR6/NTb
	YehWLPFBNILktR6NszwGVg+Jx90UJyGPLSJ6wXCLiieTGxfRH9hlOFbk+NqwAGUkTkA/F8BK2UO
	B4ySJwHfQXcxcGkqLkM+h7GAqt1UK9yYVSdQBW/dDH5kwRkFisoCQjRbU1hl0ij4l3wxpNxXFtx
	wY3UW/yuoxkWEjSTerwh+Laj72jHhwcIwU0jYAVIru7tBzggp/t/SZcknbYjj8SKBPJaDbiXNyj
	5jAr+mJeGx7ErMJu/GGpOsy0BeyyJR/h1toQ8CqYxFlYXC5YdbbFpNkcOddY8iImTBLkGaUAH4z
	P9DtTwund1MAJHX0rfv2awqbu8j7/QsJCQZbZ0uWRb6tcHuIgiXK7zJ1np/z+cxKFEnfqa08kGm
	bYkp8mOalX29IKV7/ndQPBOg92rMcH/wGfaSRq6WQ5oX53LcODX0xJB0d/onbuoLMU+W+PhoHbb
	DQneZXlPW8LhcFLvy4oXF5gI+J6/3tpFIIbay1VR5g3VhsLbD9bgXa4fyT3WOfrKgNVzQv8pAnD
	58kve0hnwVgpYvrWqLh2xpBHVypzwqUMtfT8tc3SkK84wregFI0yGQgnaguNix/P5GyCsWR9B6h
	md66FEzIusTk6hCJ9ENENH3lcdsava/nsLK+3XdNe2695yR5bHCRGTl7Xb5cqVa851XhUPOhtNE
	c=
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr308377315e9.32.1798618110469;
        Wed, 30 Dec 2026 00:08:30 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm52822105f8f.33.2026.12.30.00.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:08:30 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: memblock: reserve_mem revives a range that KHO did not preserve
Date: Wed, 30 Dec 2026 10:08:23 +0200
Message-ID: <20261230080823.28115-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1BCEB80003
X-Rspam-User:
X-Stat-Signature: e8ay5nr4hewpbs55sxyw7iag17bx4zhd
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798618111-356267
X-HE-Meta: U2FsdGVkX1+ESeyPClDbs1lf3z1Ezbd41iXT6TiXUBfTNi5i0USfDXRbGfwiXASGyW/mPOshKS2XrFJxgIou+238XJabkYvvOKdfXUauA0kEYacogVABFA8gH6121WbFXWUq/wMYTnNQarj7J+mnFi9oDfqOPzToSfiO1yMDnFlUWxwnGaohFXmDk+rWzsm94aaM4iRl24IxCDSqFbETHyYyrlesxNvbOijfLAun89W1PR3KqCsW9cnh+Ai2gerx4fjp+hMaroeERka2D5WTGuIcMtYLjS9fMyINv4Znkg8OzENZmMVatd/bjLIcCgmT7eTBZUIF/hpeSCaU/Mec8qqm3hcAjCligc0QhDkJIBXQZ7Lez6RM3mpLCiqBAvLpqGCS9/pGDB9nBgI9O5bP45xNkERCGEBTii1ywrP9yL1QcyneLDiPeCveYwufdgQiDOCVJlnKwrCcfXyzwwJRBnu7dqMuDGW+7zxNnHOAiJN4eQfswxDI07Uc4Qwjy+R6QDJG+BcwlB6CBtE2Nw3pDPe3TGRhs59Zj1/A0wMk5UFsoEhrnWHgMYDvwlDfbyarpXO5pJYLvVkLn5nNYVRookvgyGkunjkRngi7YvJLT/nSEj2iIUoLDOqKq2OUWYLSu7Rg5vMAb1GT99DPpq44OGWPtpw/zsMWu0AkVq7kzO9Fk9Lb1xNnJXL193lko9w6aF5wOfwOtJ0e9o4SJWaqy65FvWEv6e79LSpMDanQJwfH0u2ewFYVhp95RbKe6UsBlx9WP1Rt3eY+haGz5ZeYtHaDqZTy1HTtdYvfQAyvmEXTeqX/pG50WDQhMHxVlNFtJb55+d0OHf/Owhqhksc6KUFTH4wvt+cwiupYy7bIBuYblQSjQV854wIQrHSFMHG3bXSCWoI09ygedGt6XBsJQGKRxnTXPfXn+q4WiPcscIhBf/1n5YzEi6AAByfXsLSQFK64AxQHnarWLcQ2cXS
 80b4yL7u
 EXDSR9t1xAesPTvbE2VgnbR7aK07aaYjG5OCBashI9CiZnMEnppdLMDv/FhnFGfHa7aSFyU/IEXV4RBN0ZgBbF5RG9RK5/Br5xiDrvKPW44btxoneLvsnJeDjKMAY5iNlRIgkFivCk0pG+fDxkZdJpPUUqaTzEtSFf3VIOaCQURnRZydyegDQxTLuffgNcSFGnqQpWOFi3/fau/piTYsF3O37X0GU1koXVVDnfNQ8/+z292Egm8w0BVuDujITxrWMoS55tn2N5/16OvF31lJiaTvXBnK2X6mMU3RuUb1RSfJHZ8aIvYTYphjyrKFlHSDznRoaHtagRi/WB+eVMffpHX+Scb4iToJ74ckUSuAHWaYyxD3M8ZXDHYN3uC2hdz6+0lllipz9LAcn9a8e1SQuKc5zOHJX4U064I4jjm3snzk8n3U7WVRE+GXgE8DJBkIzFRkH9FK6WrM/NA7Mkyx4rDsVadMuRghEdnXtbZwJW6FpgC7Kusgi2M+nuMnzBSrBdF/XsxCNMEDvYt8ak56qaswd9fvwIqKkqskhIjbfBellHp9aqfjMAVDGZfFpLqBOJ0xNZNkE4s9ycv4u5QJ/oJMwytyhag/JEbtI2dGH7DYlIRdngKnHf6ILL7dbqad5UIFScGHpsP0MpSkQ+SWIceBXWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

reserve_mem_kho_revive() checks the compatible strings, the alignment
and the size of a region, and then uses the recorded start. It does not
check that the previous kernel preserved that range. A wrong start is
therefore accepted with no warning.

I found this by fault injection, not on a running system. I changed the
"start" property in the memblock subtree from the hypervisor, before
the next kernel read it. The guest was x86_64 in QEMU, booted with
reserve_mem=64K:4096:oops and ramoops on that region:

- v7.4-rc7, start at memory that was never preserved: the region is
  revived and ramoops uses 16 pages that the page allocator has free.
- v7.4-rc7, start at a page of a memfd preserved through LUO: the
  region is revived, and the kernel oopses in the ramoops console write.
- next-20261214, same memfd page: the region is revived, there is no
  oops, and ramoops overwrites the first bytes of the memfd.

In each case the only message about the region is:

    Revived memory reservation 'oops' from KHO

next-20261214 already has e7501e73689f ("kho: drop the handover if
preserved memory can't be reserved"), which reserves the range on
revive but does not check that it was preserved.

I know that addresses in the handover are treated as an ABI and not as
untrusted input, so this may be intended. If a check is wanted, the
preserved memory map is already set up when reserve_mem= is parsed, so
the revive path could refuse a range that is not fully preserved. That
would refuse all three starts above, the memfd ones only because the
region runs past the one page of that file. The map does not record who
preserved a page, so it would not catch a range that lies fully inside
another user's memory. Is this worth a patch?

Thanks,
Seke

