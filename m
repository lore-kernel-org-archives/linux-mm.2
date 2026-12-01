Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D884D606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FFcr9FgS
Received: by kanga.kvack.org (Postfix)
	id 97D1C6B05BF; Tue,  1 Dec 2026 04:07:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92D8C6B05C0; Tue,  1 Dec 2026 04:07:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81CE46B05C1; Tue,  1 Dec 2026 04:07:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5494C6B05BF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9E17C120DCF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:22 +0000 (UTC)
X-FDA: 85494835524.03.D8E886D
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	by imf06.hostedemail.com (Postfix) with ESMTP id C8FFA180003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:20 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=FFcr9FgS;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf06.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.43 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116040;
	b=q3Ovzxv/pSy882tgFRL5GYGYbUJRWIhebsx0newF2LG2jTPRHp0qEdEvG0Q5DGY07KyCLb
	f1XE2RR26RA2aD5HVCb8K4X9RiP7Qp/KR58B7z5Jxuw5XE1VN2JvL0tKmstnHKX1mZFhgz
	sUObB8XTdOGMK8fIIC0xY8EomSNfhEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116040;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
	b=g5slRgM4XOagIGZzgJjmVZw30wBglg46n4kvIRjOHYI4CUlTHiqptWIgYL3wMF3Nk5v3TT
	3KiT0vGB8GNNYiKKFStd7TRQLq1cjKgu93lGdqUQx0cIoSMS56Z/4TozoyrXXJhODk6VQ2
	VDD8wE0wLaIZHeKkhJNft+yu65nWR/w=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=FFcr9FgS;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf06.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.43 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so5300577a91.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116039; x=1796720839; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
        b=FFcr9FgSnZgV6Y56JMrqjNaSN8wYwoFOzo3x3XlKqHeXPAIQedoOdSQsOIAAXbBIGJ
         sjN6T/ErD0zg/CPPXX53WHPywCt4DZvFTZRdpu5Nxc/dS3R+2/3k5KtP2Jiu5snJDHYw
         LGnPqavU58X127S3Qx9KWCIHW4uKcIWE9R8X0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116039; x=1796720839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
        b=zzBJ3B5hgpEy8qG6hCWATBODFMrwezxyEy2aKoS4xN+yQVrKh5iK7VSX4SwToeStHv
         Il/d/Gp7pm1jDECcxzmMLvYxYlvD8wB5FK9xPPaEQJeD37/jdcM/u+Mwj8cc+wS1Rp7j
         hoVrB60Qmr+Ka2rIs7z+E9wiOjvREgX4358bFpitdkk+4tyGSWrAEMlpwMLF4IWCqdpC
         L2+B+xEqyuwbkHJE3TnpHEdQyWiz8uu5D9jfj5+zitCEj5Ju+MNrUfKWJ2YcSBqnPpqC
         XtDL91xVBlFM9M0DV0QDzL0sPyIYD1LgHg0lI+sKDVyFcbRjertMOQ66hf9DjAWQ9Wgg
         UHOw==
X-Forwarded-Encrypted: i=1; AL+hErHKHB3P2UQXqydWQK2PdQNvfTVyZPLYx6GKOz6r7XR6Y4oXAk2/DbFfxjk+nRH1uVjVNebqs6+qsQ==@kvack.org
X-Gm-Message-State: APuU4Z9A9HJOSUBfkjlbKJHDHBpudoasuW/Tzp7QRz/I++cAqQShi3Ap
	bZML3r7jtsiEgQWVqLOeYj/I3RIHZBMAuzgeWowptvvORABTN6JoMZ164jV49Fpkmw==
X-Gm-Gg: AZFdTZcfWGT1w0r9nnkUkV30JmLj9Y8mWKHL3hY4fN8iw6U0md7U3srpc9Anhkin7fL
	nqaxGtj5kEQ71oIv/GkivcFygxs2dFJySU+FFZP5OfnHSA3dpbvMi/Rt1VKBx8FgDF5LEREkFBS
	ojlkObLURGZvPMBTuFQbNn+dypfeMDrFIjz8tVR3bwQnTEznpFKKaW/S4yWOfT4cChWbf9Ve+h5
	ffVXxV2lIeJGovSJavf02ktYeY/ZREmH6ATtqsOrDa0mR6QBAQo1EgQ0sLbV+qjH7adx8Bv76VQ
	CIGfQw6o+ykPuUwyII1ct0bL+P85SQSlkXaBPYABzV9UJt1af+LnDgBh+oKZQgxqbtVPzeP1frM
	Lwn1FtbMkPMSlLQi4OE46TQeUFhCMqduzPDsVFDcCRdYzEu9MCUMBI88p5mHQIDD+CjZwqFWjg5
	Vu2HUwr73vFmrkVBKYKgvzR0/oxykP5avZGiTRIqQMm2+laVAFXOP2YSDztQ4bkEe55fXi/UqxH
	QhdSRfTMYg6LqcEFQEfpC6MFZF1CVqRiLYFqIxcS4r3J32Mak8e0LwOhOi2tE+kyjLIpnR4zyYj
	h9UVes2ZAmiZaZKe6ciSBcOGhcEZFNNcRz/4iIJOWk+tLaZeRMUPP+pwduqkYlu8xJU5kF9u8Ae
	Xd+3W+MFyZug2PkkEyA==
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b41cafd797mr36845809a91.43.1796116039637;
        Tue, 01 Dec 2026 01:07:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:19 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 3/7] zram: defer wb_ctl allocation in writeback_store()
Date: Tue,  1 Dec 2026 18:06:36 +0900
Message-ID: <20261201090703.1040645-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C8FFA180003
X-Stat-Signature: ebq49ncccekdqpybqaryrkofahusif5e
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796116040-817810
X-HE-Meta: U2FsdGVkX1/XrXnSsHbR4WABW4Ttry1ScdD8Q3oIPlhVjwQPGKReKlVmowpaRHJsnBNv8SyGi3aroeHfom41utmXctLQ81/TX7cCavlhPL+rth5N6Db/6tVwOUVEssI6OWZ7SLK0cH0SjaY/YBtgAjYRQugL2NzDPlooCZZBBfQcWB5PQoA+4d7umJDIj9y9CFk1q0InaEJCwzdLXs3rFUaPC9A5wPr/GT8rIT1emSHAZqay6iKlQ1hbOX42pfPeaupIneOyQzPP3s4Sa4s55/g+fIfL7n39NCzYxRJ71CBaFJnMHmMShZn2Mxwv5iwhx2X8OnpZOBnVKJy+vOlLfGLTVMEZqXkRRZfMiuYPwhn9GCk13jz5ZP7nRBB1bDqcmQ7pvXhfmflrwK/ysngrlFrTwFba94zyfA4gqY9C3oi0G8EGg6PvibY4vj3DJyBCOk4hjwwyAD4MCr7/nEttIQx5w0/Potut6wpl3D5H5beIt7m4o0jYDrcmZFwKyjspwlQtENX6mU8N3Cu0pA+nd99M0TI923Oi9PQYITGC6foKnkk1U0FgeVNThcuHYupojqmicqm0Ub7PlPSwZDkE0rj76ucAPPhb3ywuBiz+6LJdyJ0ywNin7EgUgwxzDaRdjncXQgj/7bddsPCdz6R9QYkX4G9zqMT4jj+Y3T/PTrUKowP1QOD8Ibe3Fx40+URbgoV42TtUZJo8KVt6EeV+qLNFcBkP54WfKiImmgVH2CNNmRhWgD5j+LjXbK9RRyzycArpEnGi+dpBbAgqsesk2pxgHm6mFiETnSXsC0Owq5Y7eZCtGVkRKqN6ayTIynZN7LHDWOWKkDqkYxR5AN6MCkyWX3i9TqBrVpU0oWZFMqezL/FCft42rN4faKirQZQmaB34Tqa1mF+VSLmbiJxEMpzAWHZckbFLAFmXUfRGJk1WDkE63mEe9oyUBh+gOXR99I5+xbeyqdsyLXgz0tK
 /VT6S5lm
 9i6xrTNXgm3sOuCo3+Q+yvMDWqRFrg7iwHyMQvwQO8UGYkPp6sr1i0eGhoGycUKt2pcjot/UB53nYDUahWIli+d0R3qfF7sH7PJ+cJQHKG9PwjiHYSnCNATAnGNk0wM7XFDTtWl9hkuLlh9VdlYTdZahCv/o/s6j6C1fDpw3I3vYY3RCQ7FAwX68TPLfEuIw83NnN/k/DAe+ga9ZvgBZR+SJLn0OVueW574LF4MZWy59eI/5QLxf8wQ5ZB7hdx1I8O2fKxkQlGNe/MSDgQU5TNnJXqiZS+47ZyY/O4DYJMMFZ2QpuveYfMrHrEvWiLpsitTzAIIc7bkGjhI2GIVhCWMDyj0rAG8vZkKvH3lvnaKHC8i5Tbihm8tQ9goIFnPvBOMPJLk4DVbGmfe6iJVZHk06bWcNBd6WqOLc5I0F+btshqgBiKpszFLgNAI/MVI4j3Fci1ytxak0LkbOEFjUFrUvPe2j+t73gmbTOmIc0zqJhC6DNpuMBf1/0mzWWLZC5zcSXoKEDdB6b539LwVvYEur1IsWr9sv8UCv5oLx4fgin4gwzB3wqZYVPtMSPIB0FlEQT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Defer wb_ctl allocation until writeback_store() has parsed and
validated its parameters.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ca12c1918aec..76778089b376 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1277,8 +1277,8 @@ static ssize_t writeback_store(struct device *dev,
 	struct zram *zram = dev_to_zram(dev);
 	unsigned long nr_pages;
 	unsigned long lo = 0, hi;
-	struct zram_pp_ctl *pp_ctl = NULL;
-	struct zram_wb_ctl *wb_ctl = NULL;
+	struct zram_pp_ctl *pp_ctl;
+	struct zram_wb_ctl *wb_ctl;
 	char *kbuf __free(kfree) = NULL;
 	char *args, *param, *val;
 	ssize_t ret = len;
@@ -1302,12 +1302,6 @@ static ssize_t writeback_store(struct device *dev,
 	if (!pp_ctl)
 		return -ENOMEM;
 
-	wb_ctl = init_wb_ctl(zram);
-	if (!wb_ctl) {
-		ret = -ENOMEM;
-		goto out;
-	}
-
 	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
@@ -1370,13 +1364,19 @@ static ssize_t writeback_store(struct device *dev,
 		}
 	}
 
+	wb_ctl = init_wb_ctl(zram);
+	if (!wb_ctl) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
 	err = zram_writeback_slots(zram, pp_ctl, wb_ctl);
 	if (err)
 		ret = err;
+	release_wb_ctl(wb_ctl);
 
 out:
 	release_pp_ctl(zram, pp_ctl);
-	release_wb_ctl(wb_ctl);
 
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog


