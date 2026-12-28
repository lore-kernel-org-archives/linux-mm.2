Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1390D60A2624
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 06:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eovEAiSn
Received: by kanga.kvack.org (Postfix)
	id 109196B05B2; Mon, 28 Dec 2026 01:30:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BA386B05B3; Mon, 28 Dec 2026 01:30:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEB296B05B4; Mon, 28 Dec 2026 01:30:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CAEF16B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:30:22 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C4B212016D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:30:22 +0000 (UTC)
X-FDA: 85592417484.29.97E8D67
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf13.hostedemail.com (Postfix) with ESMTP id 61E012000C
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:30:20 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eovEAiSn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of malhyuk97@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=malhyuk97@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798439420;
	b=MSE30dBCbWxVQ0r14hfm3TVXQ/Yyfrm8bLOybvawhg1I8G0MC9SkNAkaflv67KfIMMuSFb
	kS/tu2h56+pieRtqPeKx3qmodDqbJupPssyxha/4hKCyCEnRMj7Y1QMBPrpxJ6spTU59Rj
	vZwqDNBvGzZ1ZJJepOO9eUuPnX348Fs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798439420;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
	b=cdGek5Ss/71k5JMXdg3Nh9uvVOIfsKjx2F4CEgxxZN/bM/ByOa3xiUBveIu1zXG3W7/5YC
	x3A3If7SJz2b5uBHEbGBvKaoEKNtTiLFKktz2qBT6ubQNhzBZ589l7Vyz5A7VlZR4XDnlI
	EyXLLpzbJuRwwTqXsRKrVTz4tcI96DQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eovEAiSn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of malhyuk97@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=malhyuk97@gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so725948a91.2
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 22:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439419; x=1799044219; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
        b=eovEAiSnExNvJHQkusZiu6Dyv5pUUHxxnGotgUILaps43sLMXlfgfdwNwOGV1ED1Ut
         33GiNkO3QR7ri9a7aIFZXeJ96Fk9DjyZhlKUd7vR2eP5tyYwyk8HAU5RaQj9lPPbhOQY
         sTLtTdCLhQpaSTfNdNhZhdJzkRkXO2G09QOtxJWTD/JazkoB/caG5hp6bVvhXPio/uDB
         r1jdL76YAdzsEq33mDaxGVPYbU7u5LDmwoFBYSQ70hZ7k2NNTDTMYKUYSky7ZM1Aw4Cn
         oPsU3xHQC1Jre2Erzfl2vWclSNy8XY3xqUGIGYe0vU22H+2Qkrw9cl8O0VdqpkufjUhS
         QIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439419; x=1799044219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
        b=w+8J9uqNiFrlOULyACsA3ydB4ptTGjwMxNiCt7lbJl7r9xJvllv+l2ctB5eKpgz+Zt
         GFK+cCanxjLHKJnS7nDA9G53nHkSYtrKiFKW0o05QLWmv1IKTpF2eQrU+66Z8wl2BpRj
         kiDkYYDwwt8zwmZKY9SFEVS+K7KEpDNrc05H9Ycie78Pc7OdCMwsRKh3YyNPFsO+Uxa+
         AnforlLiM82OhOpQcNImprnrUmdi2xdiijUM1RNlSgkVCu3MmJucL0itKJLn3xX9okJI
         lWr2F8CMEu+rY+ljy453aWGsFK6CPNeDfxvaXfE59s2LIsHgylZsABn4HfBeESb8oGAb
         FC+A==
X-Forwarded-Encrypted: i=1; AL+hErFfI6h0Q8LxfqyfSmkOcKJndlJO7oGV8bQFU8aL+bWGf994tQgxAYSH4SiJ/zIRz3UiMVowDMwbuw==@kvack.org
X-Gm-Message-State: AB4q+uHwdZIYpCBYHm5hb9kA6L4fa5ZCrqbKhfeMrhZmQVBV7ldtkArr
	HYYhg/9gewXJqU1yavWfG4oGqYh1IwJU4glmAMrr/EO57NJ+l5sVAXU=
X-Gm-Gg: AZFdTZdw0Yg2PsyiDmOCLJ0A6iX9QWvszCRGFJuMsAmlOTQ8Q/KYZmNZY3mfuc1fS2u
	sF3l/svdrrozoTpsWMfdy0oUQNC5QHmoIBuYhhWTbtrlZraVMAByzep4P5xBot5+ludXtiGKIUf
	+l6mk8pwOAerfp3pR2Oz1CEJNpZsD0AY9EDObLXavAcXhCdL8TagRXvvpkRsuGKzVmSz9DimEki
	u0f0WOZvwNkM6egCnY1nozaDiB6THd06SXW1oWD872MDk//3XAtI6uiLk3ipyQpgbJxr1LkkwIh
	nyrqEwcKBUIQWb1MMZPB61fj9JmcR9lEJKngCNLBD7a87z1g4TIF4ZgJSZI2Ny4xiSqZ4X8AfnE
	85wDCCiLWhVLYEftDymcI7xVGfYbi2mNKdsWG3sH+QzYl4GZe267TF/beDr+MgJsn5ZC9uhU4MX
	YLIEqYlJw8XSHjyASGnupcBhhSZHZA73VZddbvD74wG9aLh6UhVCWO+2fHfJ1FcUgbwM92t5Y1e
	3M8Aby+hKKC2moZuyJtMaMkYhmiM4d7JUNtPCQur3PRBtNu61IXsmngDPkO0UbuwTbAIaUyYRrj
	XEKfYoWnre4HHcg/29w2pZNWIDn0LWk6kiEaxHHHiVYKZyGoDONj7tfClKkOQvZ9ZrL/VKd8zRK
	fUFqyJZn2pTHn
X-Received: by 2002:a17:90b:51c3:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bbbaf8ed88mr14547474a91.4.1798439418998;
        Sun, 27 Dec 2026 22:30:18 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm40459746a91.14.2026.12.27.22.30.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:30:18 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: akpm@linux-foundation.org
Cc: willy@infradead.org,
	nickolai@csail.mit.edu,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Date: Mon, 28 Dec 2026 15:30:13 +0900
Message-ID: <20261228063013.1878730-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228060024.1838944-1-malhyuk97@gmail.com>
References: <20261228060024.1838944-1-malhyuk97@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 85x81k1hg9q3ux7uf69zcwc84gj3b91n
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 61E012000C
X-HE-Tag: 1798439420-815329
X-HE-Meta: U2FsdGVkX1/hXhJdCSxY+UgrmgUOw+2NrIb9PwkIkT7Y2blRmBj45Sq9sZT8UGfQUhXal3DRry7Spkq38Oty77vPOAumDA6JytnaEMhO3MvkCdzS6NSf/0pdvF+JFmGe4iuR956QZ/ydUi0qC7PQfPkptdbM80ZBDLvob/n1Z07Y022GMJ0VK1d9zjBTZnpVlrbrehJ+OmU25kblajVL5VPnxpEWYDgojGtE831AptkgZNr3lQMfc/tKBAVtEmvs4ldrLrd+XRCRo19DGwUaLMgTTw2YCkh1beVvtYRTgrTobulC4WqEXhreGtA8ueJaCF5qBdheZ8F22i10hyJ0sHcLskFp/gGZp7uv+OgksCuVNkBHlSb7jsuS0COesq/dKC9HHthoOXjujmFR2vw+SM4Z8TC9LYPHeAA/J/Da2GjDLEi9bxhaoZi4f2UiHJnTpqvLteJ3SULnZx8oVzjMn2Tp8YzTOdIFexVWLfSWI/xc12Dug642MBCMs07C0ohKfiNQRmG8pCbDqkFD6CBJsyBpzeiBE4mFDmloJfH668WRJwC6NgsWYFNADf2SkRNdkoU0jv6v0KKLfz96CjqAIT8nqvLgucABQpjCuVE3ckfRtxV6gjFn4QxcaI3ZstPSzwanAVaYvtKsxwA9AD6pMKaiJFDBXX1Q0LB+VUJJPEwfrbf54TwvDHQIajydsJNf4KXCoTaUS2HOzN/aTx8zPz1GqVtYtDQM52pNEt8zHSwJ+U0PbZFUSNEtrUjsqMBsuM4nVca9qHeurymdu3viUcHBZcdEsW2gj3Zb5XfxYVlEKZ4wX8YHx+B+IRrShWS+EsIIwdA8NBobZFQd/DLnpX61aBdja3VOZCVFa4BAp99AXMxPyZ0rJVVJhM8xcSYJ9RQGC4swQsySbARTfbbeFEmnM+zNyDP/KI0OBPHAI7nSR7S5aByFfvfhOl1eZ1RIJqsd1D4P59TiSGanVb/
 V8DZwvIW
 wwOhf1a6tEsYDPpHD0tM9yCImLnYgwYhkmqAbv1JDdyWSWXVfD1epBEiDQzl/8qX/GJeaWd0fgra1LcdHrAB3iwbhXPFUG56zdPZzkcvkYF+KCx8rryYM3xfmXaFbQKwLqJQo81kQWAm1FDzt5uwqLx0Wy/E72JOpYREUtdw5UWSyCAysUgF58+8KNoZa6bloQmklpSco/yTdxYePbkQDscrWmeIwaoQwiUbRi+k1iLLwZLn9VgWTo1a/8x/90N4JtWlVjzoJjzlto7TGfPGu2KBNjbb2DFU+LffwthR7bGl4meJ7O2NNEFkG1VNmlOGfZ5LQeYUQSPRPaHdaVsK2Fv2Ddtzm2GvgvZIEJXLh+taZbLENXPDzdGcAquOpwHbqFpDqKEGaimbKoHd74kwjBJBNaLE0tUZMEY5pQ8/+qUOGMRy25hhAE2RoCKvVFN2eO8eAU78yRsABzPahDXm0t94fCgAOnpJP/Q1T+C4hxcY7KdXzbFTwoEp3ajf/PU/hA+zXHhdjw5XhOOkLKI9iObrcauEA5zoIExNr4QnsBG7hwjZ3Z/xi3UgvLn4TbHPUoC6gqI2gBBKjx1c/rWdL/7Zp9izav4MxgzvmJtnoKDrhO8Lne+85Q1nLtGT0WrKmWR7n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thank you for writing the test and for the detailed testing on 2/2.

I read the test in 1/2 and ran it on a79543c10b20 (gcc, with the ASAN
and UBSAN flags of the suite). I added one printf for the counter:

  without the fix:     2 linked frees, check_free_unlinked() fails
  leaf half only:      1, fails
  root half only:      1, fails
  with the fix:        0, all tests pass (SHIFT=3 and SHIFT=6)

For 1/2 and 2/2:

Tested-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Thanks,
JongHyuk

