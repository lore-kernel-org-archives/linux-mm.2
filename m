Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7017A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 22:51:22 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 24EB56B00EF; Tue, 29 Dec 2026 17:51:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F7026B05B0; Tue, 29 Dec 2026 17:51:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10D416B05B1; Tue, 29 Dec 2026 17:51:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E090F6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:51:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 557191606CA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:51:20 +0000 (UTC)
X-FDA: 85598518320.02.D719BFF
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9E59580008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:51:18 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of 3ZTk0awkbAAo289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3ZTk0awkbAAo289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798584678;
	b=BNc4bz6MR9YDcjx2PVd7UGiP4srL5DIEEiqxaDlar7EsmXlxnGJWzWOYt7jqfmRudRHQdl
	KgBJc64+8trvj/MJHiszz28viZEmYfX6UaNY1maAWLsMJ1QRRsDlowr30YZGMcnw7a0YsJ
	R+M9r51CLwoMbp9rmrOw/GDhPn2+l9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798584678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=2/r0FF98lKxBdAJ9v7uKS1sTMSWmrjHx73aTK4hNPKfUlrB7AKf69wo8zoNjaPPybN0hM0
	nUB4itTI9jal5ZFJr19kIhgwMVzkevXlrhNLPEpj52lzBWhZvCsBPgI6WdCz0FQdPeGOzE
	m6wO+DAVfcQS8AHhxycwUjiuVJyIF18=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of 3ZTk0awkbAAo289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3ZTk0awkbAAo289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e778acdbc6so6899499b6e.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:51:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584678; x=1799189478;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=PSUvblRjSnR6ZxoefT9HmNT1hlCWT3BAjNZhht5LtmG80J8J4saQts9A174DP3a6r8
         qTfjlg7Ji3HXgRlacJ1ozXQKUaypcdhBp6/8otgQPbOIx1mFG0VMQYrrj5WnCBqJ92Oo
         9C17zjGMD2mOz3N0ZpC+TCLp5uHdajzkm66xrkZUzGPHyTjQRFSAqlL6w6rbQpZqvNja
         1GKVBQmFXZypj/PQp82qD2eKY6MsMA4HjJCPH+3H7NXukDuvN2LsTJPHQLNFZbYF8rJO
         V9eojiiAyCO2C7Cbf0ChOE0wg0SkRUo/FE1hx4yaq7boTvcGNoCdSf8rC6hA5/dv4V4P
         8rKg==
X-Forwarded-Encrypted: i=1; AL+hErF9a1aL2wci53NFvIWMGtoZYCIky6HVZUJKWraUdlkLJWvGhL1k1ynsREYpVmlh3LIRhgMYt2ArbA==@kvack.org
X-Gm-Message-State: AB4q+uE7N5NjvNhcCR2L0Y40QZzpHmsuXPqfAbVtB5ssd4fEGrqv9ED6
	2V7ayuxYeB2q9twD8g1LiJXQt/nTc9JAalsGWLO2jvkWgV3cxwWAWQoZzHCrus7jYBjWob/2F5d
	hUnCwIHagLeqMFCwS9llKl6SWxpf+vQ9qjwm56jEV+9qQ7eZwBiHlHXP3Wt8=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f24:b0:539:4d53:170e with SMTP id
 5614622812f47-589a4a68f04mr20864348b6e.43.1798584677840; Tue, 29 Dec 2026
 14:51:17 -0800 (PST)
Date: Tue, 29 Dec 2026 14:51:17 -0800
In-Reply-To: <6aea6d67.1a5b5d80.143fc4.0003.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b343965.be6d0952.1f44bd.0021.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in kcompactd / try_to_compact_pages
From: syzbot <syzbot+212c2d1f47994035cf7f@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, hannes@cmpxchg.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-trace-kernel@vger.kernel.org, mhiramat@kernel.org, rostedt@goodmis.org, 
	sashiko-bot@kernel.org, syzkaller-upstream-moderation@googlegroups.com, 
	vbabka@kernel.org, zhujun2@cmss.chinamobile.com, ziy@nvidia.com
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 9E59580008
X-Rspamd-Server: rspam03
X-Stat-Signature: j3ff96fj5rwn6bywf8e9s6md97s8n8ps
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798584678-781022
X-HE-Meta: U2FsdGVkX19aB3jv37YOp1ZvZq0eUH1RT8lu5EJcBv6MqT7C6n9aSdJ+kQqusKInDDT3ZSds9cKILoNfDOlhprg88WVwChN/I45V8jhaOmkOe4i3rdL5FxDURkvnmclX63UADXOKveZvEw9x5lnTSqp7L7crg9u+v6KGa9K5vDbkXEE7r+wjuIQDC9twFh+istpQwDPTb7Ls8l76cbnm8WGcy6jLZZGREwedO/cIaSTQtIZGsBDJqn+8WKImI61ZJtPvO5j62uweNDZuku5ZZlO7IXQWuU4elmikIxWnK0efUm4BZ45dzyVcWc8tuAlSv4sHbs9A+SMpafr8xlZXPAhSMbCQChADXuqRelQawoEmAub58IWcch4cmsojhW+yf3db6LwbO+nLi0QFhw+Nexq9+XgHYrWYhQh+eY1B+DpWwqowbVLB5Op/1Q0xKB7yTLQGIzT5mSY1aQ41M9ODVuRKwt/HXrxnigiK9oTczl66hjyEdbdRisN8LeRUwr0K2TRCm93rod0y/BgJ1x3Q9UtMU/QnCEwQrf3+beT+Ox8eYk8Trv6TvzFLeq6KfE97T0gRV5+JwAxrEsaSQPoSFRACLnHNDllPh2YmT0U89/sBJUQflb7Qbq0P7EHr8E/Aq+cdeBqCLKO5CXYTzMVMlnLAx6/noprjuUhsAEHNCt5r+HSkYZgUNiKYbJ/Ze+0p/tetXKrOVe9sRL2bUVJACrmzja3dSx92/7r4PzXwe7ebqO5fHPl0QnbD8VhpI9YaR3VKyOYX0ulEU7Heka1ZG8LeQd7LO/glQHApTsHfVG8xCcwVL15ksX7bK+to2mvnpoDjK3MUyPmwa4yvcktWETt4Uto/vFV4tNGrY0zIPXCfZiFagSMzpWk//l6WImY3FMcER2+aJ4BSux+cjHdbLR8NvuOFJqA0TDq+jeHtMtDpkelXjon+2jgyTLf4OTZQ5A7h69Jl8gMQ4GvqWXN
 A/Mm7DmP
 4FyjnrLkLrHQrgUI29zZmwodsxMKzSOTDRnj9IDVbx4XWondDAuGfGJ2TKtakxE0iyJ1u/qUUZaNr7VaZLbql/UL3kWk6vgn18dVJtcymiOGza/1gup2okvROJXwvH0S2fC4RrYbxqTgwEOXiWOv6wcD/Y3NPSesMHsSUOIvp4sOTSVx2gGZJJWQ3UZvlA4wKJue/MevuvDqL/3RnoRAkLKnl1yiKZrotAmpXBYSEF/3Aq11v+GwLvONGdwu/veN5xc5ROOD22tuz1/nZAC7mIaqx53UlSBIU9eeQ0UfpqEL3GoWRBgCjFLWUJd55tb2fP3QwpkCJ52RwcrqktvFd/YHvJVOW8ComorVJgn9GYrZThqdyJ3FLxJz2hEYIhxYdK7WLfqDCa/njlYVjG5VoOCt1ZvJJE40G665wyktA+ZLCkUo1CjVj99PHaRfSkDyZdAgbS9wMBVNlZIVErXXEWZZyjScMyD4VaaoS6KWwJk/B28kU2Q9+bIs1awrne4cQbrFQbKxaljj1O28D7/Vm08Af+9gyJ/KbTJI+6K4A1Mj1JnHZcqa0ZCJvsJT/nTFAHqg7FQeMpttoZA5t84iqWRaj9JUvv0sasDLRC9EMAG0YWIHYVzvlc9YjhfwGfeRPdf/awT/awp/Z0DNwsoJn9hRNtG2+0Mk1c1o1OHRDe6AIlGpbmtbzrpau3QVyB+hCbFTktK6O9PyFExh0EbzF5txZsovYGrXH1PAafwNDeNjj7jyL3283gpBpo2hibMUOJpd4+zUkgT6ssQuHDt4PHXc5U9SO0WzMwqmbCkFCJI7QJC+OiirS2IyZuadC/IlIm2e0kLknNDGS27lXpCOB2qIoR6Y9vqQwNhkFDcgwTdJUaDffpPfL2ovvf+w+HBYdC4V9C8lMPEv2435V2uj9cGWLjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.

