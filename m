Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86AB1606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9j4y1Dl
Received: by kanga.kvack.org (Postfix)
	id 311B46B05B0; Sat, 28 Nov 2026 13:36:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C2796B05B2; Sat, 28 Nov 2026 13:36:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18A426B05B4; Sat, 28 Nov 2026 13:36:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EEAE26B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:36:22 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6E3341406CA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:36:22 +0000 (UTC)
X-FDA: 85485383004.10.C01D8BB
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf30.hostedemail.com (Postfix) with ESMTP id 967458000C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:36:20 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p9j4y1Dl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890980;
	b=JJM6bxk/3XgZLhzSXy7qYNAcHqvbmHb6bgvP9GVIkIJ0VHsTEgx87LjQMc35WNCA2R6042
	rej25rVunDyD7IUgoGBCRgLjXjtuNTMgwjaz8J3KHyh5QMvTFsdFx2UgR7DkqFlm76bAgW
	1dTbXe49Z366tzyGAmeSz1p4UfvyJow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9kXoZc+LvRMujL2YKuCobF8fQslSPaVKonBPPZtsRgM=;
	b=BQTQZGMVe42GeDQ1E8SD9y7IO2H17ccEH1Bs85kcuS4dJ4DSQk2GqZnJ/TjLMVAaFwJ1j0
	jBKIH6Nr0TgPbXnJozlyQLnZg4RlYKRV0acmxK+KERNOU3UrO0pw9Gbtp+rp21n3oTJvHv
	HnVHBJODfQX68o5Kif3GYJfHFXa/XBg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p9j4y1Dl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04fab527eso68680295ad.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890979; x=1796495779; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9kXoZc+LvRMujL2YKuCobF8fQslSPaVKonBPPZtsRgM=;
        b=p9j4y1Dlfby8XJJ8hKaMGcwcoFdidwi+OVrRI0S6IP0pXWXUtdwz8yNX5SLgVglF8D
         BG3QqjD48/M7rfFZINA+M9jAZHGAKNUEOx3Pe4o/JWMyFQpRYZboruxYLKbdp+FnzsDp
         nv1jkESDh1kE/fPHOEOvnBt7W2GQP2fjwx67AxKTTwMBaqp33O0E/StfUJxGTr7f1G7Q
         tbHobwhb5TSxUYRNO6KFBtiJXV0bqAvV2EQiZBBsazQ5MzEY4Sk7h3wx45XJupPdj/4u
         6zile44kxn/oJjG3pumzU8toGwiL3QkKvoMNNpKe58md8Vjj9BZOWivei8MB/bSivKLq
         5FLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890979; x=1796495779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9kXoZc+LvRMujL2YKuCobF8fQslSPaVKonBPPZtsRgM=;
        b=WHjsaXtYznrNG1nch6qa0tJYwAz2gCGf/yAtefJa92I4ivZQBV3rY49V0Jy8TRiWIy
         R5O8AKtn8R1qgrY32yxtwYWf4tn/ZvyvGR1L+LVN7mCF99FWqdlAqHyXlTjo07kG8gBZ
         ieBMWHGxtqK80jVvlN8GRbIG1kt54LYFJcLxRdWRDln2Mu2wfiucDWdR5NOhbMI6fJGL
         uQXc7xI61VJqGF356w+P7+oFHxZmepSjbQ9q0NdHD4oMcpaGDkTCB72yTuo66c+EPZ8+
         yGENRoJsntDb4FMOD9KztuVoVkLLWOvtwMKbWF/Pul+mSm9Aqpv97tw399mvUWZ9b+sr
         6TjQ==
X-Forwarded-Encrypted: i=1; AL+hErFjxZ8kJuij6BMZp68YuX1XnG9CgoxD4XwxyFWkxd14q/wPKzdLjLR+COAXfqIhauIXK2Hm7Yc+aA==@kvack.org
X-Gm-Message-State: APuU4Z96MUY0QkkjiYJeZJrwTVNROn1kjF/L0lgih56JZZzoTdev5Z3X
	yGkJUwkkl9xgcUgWv27r02qmGz1Zw3QiB+ZQ/5fCV7+yHvBHid+6VbLK
X-Gm-Gg: AZFdTZe1yZkd2DMfPSQ+FkspSl1jxIKIISWQY3dKqTzihg2iGc/MzqCvfIyiEedqBMm
	Ie3Y7uC1x8RpoZKubqg57Vo6I/tAs6JF/z2uL1yZieOW4z/ZJSwpdWAxpUH3CK5N1U8cz2GsMlF
	KOpiJY6T5gLkxKKLJ2e+5Ki5BMoltCRVlgiYYMUkqaSeqNrxJdbEorg0V3B0lNn/Ivt6FIs93x9
	kAWDxeVVSMoPWn+ii0z0+ZiAGzP5WZ/aaiejqfKoUjzfmmKWXrRbuSlh/jqd0oDD0QG6u1P1cLZ
	PpcIy326zFRfFbE+yQUyz4UmvWEGLJ5qoISpXjk7IFMshXGBTzHr73Gv4C0/PgGASZzNJqlJOs/
	GqZ7rsMzqYCirdJfoZXdsh6odIF8wv3NleBJTBlR1rvykxWid9JQGPBRJxkRnqfhsUtxbBdPF1o
	O1IF/9KIQPs44lwQeY/eyk29WpvPB7LzrfzfBB71PMdP6PbL+G+PHldWByUP5GvNL9qkY4xTouK
	15GkUgPw10VZd0Q83nZxyXzn1eZ0zo8mYt0HZzXOJ9e5KrJw2/62wRtVEzZuurhKaN4wurC899A
	5a6r9kPD4qaxWD6BRShSaaZHGTHYir2v+1DTdmomD2sx/BZO0ECDe1Wl8OVj45klr0SVoZc=
X-Received: by 2002:a17:903:2f87:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f03f268843mr282115545ad.57.1795890979260;
        Sat, 28 Nov 2026 10:36:19 -0800 (PST)
Received: from localhost (218-35-178-218.cm.dynamic.apol.com.tw. [218.35.178.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm85958435ad.45.2026.11.28.10.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:36:18 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	Amir Goldstein <amir73il@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	German Maglione <gmaglione@redhat.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/9] selftests/mm/memory-failure: check that fsync() reports hard-poisoned dirty page-cache
Date: Sun, 29 Nov 2026 02:36:11 +0800
Message-ID: <20261128183611.2993152-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org>
References: <1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 967458000C
X-Stat-Signature: hx1w8m55knf9c7g8ifzi4ckipzo1z11k
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795890980-236153
X-HE-Meta: U2FsdGVkX19WcNnvM+2LZWO1L5vrzBibwqITyisgCKuOMEyZVB0msVTatqPQwbBd0WkAT1X64m5XmHFWk2ACoxBnL02NFHMKKOvOpCYVaOqLPE2BbY9H7T2Yu6IQST9B8n251PJ7FiMFcjx1Ic66fZXruBfKw5seEWzuSCTfPSIZb66en5xYAzGGJ55NtUlSIVhT9MGORHjlmlI8ljPKNOZobjTYNuvjYyffhpKu2W3+Yy2XAuQy+MwYzPuMhyMg/ST9dgfxq0sjYjmu+j/AcL8zBYZouOxuOzYfd15ryi8yF48VSLqqhSKzNAgdtpt0KUWSUhkR0ruWaYYsLkdTp7DWmjklTZkcbXdbYxojSpL4ECwppKo49ktnykGrGlZG3bAFqNDSDu0zk9A0yHCdFVQ/LySR8zBlTIkT2zUqLuyJsW543t3ECc8X2iheyxTMJba3tJJwmYTxd3SAeywgCYwRLgkweUKKBN8arHrVusMrwlnNYdYKLIrGhquOas5qxqW/RnMm3mPxP4oA8znT2y0TQnqC/T5Jbao58R0LW5YRdgDfiboLljnvCcAnlaYKmnlcWmDF/ITiH/g/WR+OVM+32QGWrK8Pfgk3sWLqXSI2P5VOpPnkzP148Rs6LnAvSYlImWmkLG4ILSWUz4YdG0hvw/ymHQJASStZjyMF9+wuOZREWtF+qWfEX1omIEGRPQRa7M7hedfAD8PD2AsyjJZyoI9aQqxjtyp5mWmwiuZ6B4OBAewgZXgwqtGUMYTpcfOpe7J05k3cp4mL2IRBs1dBsQzlsPmJAhFP8AQx6/zycszrNJqlCgDWxDeL5VWLqV6xwNT8RpgXnP7RyF7GVEg9Zu4XATmlDPEzM1nSoNV5Xil1zfPAkj39o14biZoBGRGrBpXdrlJtbdFT5QNwShAm0M8QkcLbCuL39kW/U+0HgQyQvR+lcszShdRXCrDpzP74Nl2fBnQyJtzMIHt
 eu1cyHk8
 XCO5Wo6iqJrXxdfkskSldhFLfl+J6GFfj5sav5KLVB1hl+cmBhBCpaHa5f4fCp0DUTofGYTrcy+Is9yGcg1WzUfYdH2AdGBSIgKYHozloqdulmUQODyBBmFGXFjTRt+3EIfJIp86E0hMgE3KWJ9/ntOPe1RzerQR2LHsfdm12+VWvZ9851mvGmGYJYLyIJObOTr0X+9bd0HOgvHuiHrhdAIvqqN3X1TB28X2g7HUBqm+7usBgx9fDPXHK/XAnTMPHKfi0XPuYL3aVbHCagLTSoRLsincAg4mRGKT3bZUeNziAh8quho25jsCKKCV4dC0mg8ZuWLDbo8kzQL6Rtmpzq9uH1JDsUOSIm5PSaZqMrgm4geohek/9zXmTzQkl5y2NKK/1jm6hiM/egsJvyKXClo40PAIDZHrEwbKFsi6JOFKEk6QskhNL25klDs+RY2z1AFo2mdBu+WEp9p+Q3msGBHwTtuR0Js7b5eku9Nsa3BAnW8JYeM/njw9aNdVb3E/ueY9PTyMUTtZzaBUdiu/DU2UdwxA/c/M5gCGmc3WHtp50+sge/G+LrwdGcGi1YDXjeQ255RJc8SyXPuiwPhFOm84hSSQquezy7vqP4+YXUKuS11gvw/czFyoV5q1D3rrdBaFrwXQW8dCrFxR8iDcPb0WVUpS05sUzD+CkaUxt6siSBb2/MlYDVFJg6zhkg0nJrpdCnJ4oTyxPLUEvpNfLlM4t59levlKbhWluAeke2cOC/jc6Sodd14w+VAtSvSsOi9w1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry for the rathole, and thanks for following it all the way down.

On Fri, 27 Nov 2026 22:51:56 -0800, Andrew Morton wrote:
> The FUSE server used for this test was a minimal server, not virtiofs.

I ran the whole series, as in mm-unstable c5941b1abeff, in a virtme-ng
guest on an mm-new 87cdbd9bd631 kernel with hwpoison_inject loaded.
memory-failure now passes 10 of 10 from virtiofs, where the hard
dirty_pagecache case failed before, and still passes on ext4 (loop).
50 runs in a row on each were clean, and run_vmtests.sh -t
memory-failure passes from the virtiofs directory.

Tested with the help of an AI coding assistant.

For the whole series:

Tested-by: Kurt Lin <lylin1023@gmail.com>

