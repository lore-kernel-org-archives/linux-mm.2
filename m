Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2038606A682
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 12:34:03 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id DAE426B05B0; Mon, 28 Dec 2026 07:34:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D37D26B05B2; Mon, 28 Dec 2026 07:34:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFEF66B05B3; Mon, 28 Dec 2026 07:34:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 933C96B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:34:02 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 17AE61A0638
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:34:02 +0000 (UTC)
X-FDA: 85593333924.26.5A17512
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6BAEF100003
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:34:00 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=none;
	spf=pass (imf05.hostedemail.com: domain of 3N1cyawkbABA8EF0q11u7q55yt.w44w1uA8u7s439u39.s42@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3N1cyawkbABA8EF0q11u7q55yt.w44w1uA8u7s439u39.s42@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798461240;
	b=sPEU8CXwZ2xgfYb/aUYrQPbKya9v+gMkfeRrPz1gv17W14QhSS2w5imKYiKX4jBNqLXz6/
	qlIrsLloyAtkkMC/OeikMmDnPEuMr/GP0cKi+mR7zjuFomYG9WbU16/1G4HTh0LLbTwNLy
	Lv3o2agYVI9FwXcX84QNh6DNw5B89EY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798461240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references; bh=A3yuprBbSB+NNwJ1gYuXRxRhACxOGNCbKaMNx/6qyak=;
	b=Ejt9GSi6vvEI/yYNuuHCoQzerNYkPZoHCQDtAPG/P+cvu+Rw3cDIbWXSXe1nWG7WHOlH2a
	nBq8mqp0p4xiXjnLjx5Buwv/Is6AlsgM8aMD2H8b7ATqRZRffl1iKtWmsF+7Gah+w8Ysw7
	Zwfv2Ayx27ibzQjy6AcRTpAaP7BvVvM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=none;
	spf=pass (imf05.hostedemail.com: domain of 3N1cyawkbABA8EF0q11u7q55yt.w44w1uA8u7s439u39.s42@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3N1cyawkbABA8EF0q11u7q55yt.w44w1uA8u7s439u39.s42@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86621a65739so5490256a34.3
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 04:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461239; x=1799066039;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3yuprBbSB+NNwJ1gYuXRxRhACxOGNCbKaMNx/6qyak=;
        b=uY4cUEmwxGBD3vY9W5msqUWthXZWlhxNjo2Jv9KEO8Nijxvz8KjjKMcJBDKMAlilsY
         qso8c9FGCS9n8w4UstpRvrAe096ZpFziB/EvQEL4zvcrmZBP/M0h2jPPYFgWJzgwKMtk
         PGh6jfOFysq3sxacnaOgZQKNWjMx62PZrqhdmA+JrmYJeBubgzN6y+8dN3lZ3xFFU9si
         3l5o8P/VosAolktZXv7D3gNosSgYQTiDfW2OE36fCEou6OsNiyrXKSFPGsyaWCnDshNy
         G4pEz2JktOyy9N33Ql2P7zKamjSuVqS5wzvjdxu6qkg6vM+zvTF4ehNy7Dm379COVcIH
         e0xw==
X-Forwarded-Encrypted: i=1; AL+hErF6rLLpiMQK+CvL1hTEOQtW6RGcJHOnOS3Oy5OGWT/q2ou+xVWa+yTPCBpnaob0H/bc/CeHxRKn0w==@kvack.org
X-Gm-Message-State: AB4q+uEuznvFihPib8GiUJ/6B8xlkUnHRxFBjWTqsZEbzTXJLIljidvh
	zLYaOmCwNfuCz7UsPvhGq+nXo8Q6IUXEM5m4HyxSGeH9TQRWkn5juJqhCyK2t25MWuodiTfh0Ez
	MDapH/+rmNbAgt54ZYZ8xTEvdvr5d2YRMRQX+uGj/vzNYsxjh8pxYxTYu3ak=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id
 5614622812f47-5899c7baec9mr17806066b6e.15.1798461239449; Mon, 28 Dec 2026
 04:33:59 -0800 (PST)
Date: Mon, 28 Dec 2026 04:33:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b325737.7f7ffe79.20474.0014.GAE@google.com>
Subject: [syzbot] Monthly mm report (Dec 2026)
From: syzbot <syzbot+lista88a52f96eb8f9e5ccd6@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 6BAEF100003
X-Stat-Signature: pmbppma6m93eh413y1w9uughur1gkmf4
X-Rspam-User:
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798461240-636514
X-HE-Meta: U2FsdGVkX1/dBRqflFvVSIJu6Plz/AP/B0+bg16DBPxNE50m67Xg9vt2j4KYNf60a9GSOGf0SUoK97yfRXJiJ/YUU4xl6BvN5+3bv3nIGcOrncqc/v8DEw3c9fPCPjZJXdqAK91rW5OeBfGioTgZmBdmkxJaId5w9TbyxP2bGlObWvVcpZgsAbdHjWZvQCLltue+NA1KUs+tIH6a1Ty04et6R8wPRMeAVcyuaIAxffaPQVuXNzbQ+nZMFRwZYNM/TGL7UPZ/m/g1stmdnUiBY4uQEOnwLEKU6EsTNkzR6D39pr1BFj4INKbXpy9xROOGC0jri1FM3hYNEy0dqpJQPcpGxgCW37nZNR8gGYKsdTPCQFNFB0A85W9ShmgWfeOjhvkBp3Yt8rZYBdB+nTXl4dlvZPj/qfmo2BS5XwHTXHj1bIxRjxhRR6oaBxXZyaQw2a1+AZWaxrrKBL7cPrc6P0zNNT6Wsv0v7cKcYzXFZw3M0M4zG4TgHM8VVTJbZzw7Xt+S7FWmidj9FMOpUdcWD7p8I6dmMqKAqqTEBH6kx5wAkOkrIdxzk9WZB/xKiqakQ82asg2fZzTJP4gu/KxDnpL+X7IDdwcXiD/Y0uNEH4oSILA8epz9ORTLCHLnnEvGRjR0Hkx8A1WklaKduX8pRISBbGpYQ/UXijg0rjKVx7gBM7BoUZ2L0xALgghiqIWBwYYXI6QjegmVJbPDtGNCX7t6HsT0FRHwkStYIR0UeB6GP1NfRlzahu3hbb6wHZa9ZvslsB9wfJ18dpUOIprt5l0ofzdF3R3/45kbNDXV83//j9aqmIr5pCwd8Gt2ajXAfJ5L/XNRbE0qSXMkivnZ+ihaisqYuVUb9C09HdE29hoSyaVREvK8waQiP3YAMqcZpfQ6I+EVAAwtIIPab172H1ATImdNsb37cspqPTiiOKr6PFWFgt8HRygQYOvEXwc8Mewg0zpgskA3rsSZg+X
 9TL6xCgV
 Y3RQ4nzLrblPKqkzTjHf4Xi9MWcF8tIO6ODrdcQTb3xIyVQD0Z07qbsMsZbOaCh38573txXaWaV1bGJbHGFaaqPXt9imbBYT/b5ChxArzDw0fDZzPa55qMJGQlO/LvWqnsj/N7tB3ult+53ZAUJrd4cf0hHEXpcfhcnHRLUJmsC095qL8Syqv/WXcyADkuu7OvPAQ9yYQkX/283j3VDa5FpKwUe/PEJwLchro3zkIXm4+6bUJ1CHGABPdoI1pgJczZZXnJAeL49nb/ufhsvvcMhODDNdzvCgLoHGLIhNpXrU8cn+/T1k2R3YHy5Ep+d7V4VftU92ag0jDUXI5apYfodqae18pvpjWk+JWCOHvlESU2San1amTcpmQTdb0NFw2Yml9pshwLKt9jaQXTyGQl+iYRXth18VrtV2SVPwvsR6e2k11lMlfTEubkmxezQb6Mdidjm0Uk4LnHg2FIOb8aNV5HsvMvMiwp1tLqSeF7KTaFBeKamYEs1n+MiPBHv6zarRDW1r4dqcEnYDUcb4e6UhVGWMVJsiDeedejGQPSJPv1gjPINaa76o1PSL0FvJn4WY+doELu3wfUSC19IIMluKb0bJywBS4DlsaR/0r3ugvhrTBw54HNpLqVhdlFeDfo9Ca7HaNUV2yxXC8kbFzSkebxmIpmCogFeopZVrkJHvjXGMuQW1BBb9rlt7hhEi5kEwYLaVUsdznGICn6hIhVkN2iXpax1xSkIvYa3nZzve147suciFflSLIFwFnUOU4K4D83HRBVnirhComTKXKVJUiHl/7S6neTzpGnMsVcR5YFgF3LWwKDnozpsZI7HFEFZY6tMSizRmsm4uU6LAemZ5jazRBHF4kmlrBFccPe3q6oCIUfkk+IvmZkSgf/0NXJARtV1SbQw1hvIRHEuTMkn/eXgS7rKHZzO/6/TJtey7/IYW/sf6+4Tam9sJcDCFrSEgtIFeFc2AXW6jTCVoY6GYrnwh6
 jXQqFrfz
 D8sX80NNBaBEjecnxxB3gcYtoIYvccuHIrB7eI7hHA6O8+Si/nPdane9spv2paCm/NojEh88t3Ra10MbSZxEaZXd91uhEWQTi3CDOihTBALCl9mZmnoEGAEeqrVbY8mKNZwDVB9HVuMof/LPKV4EhySiKhRCUun4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello mm maintainers/developers,

This is a 31-day syzbot report for the mm subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/mm

During the period, 0 new issues were detected and 2 were fixed.
In total, 54 issues are still open and 402 have already been fixed.
There are also 36 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  53080   Yes   KASAN: use-after-free Read in copy_folio_from_iter_atomic (2)
                   https://syzkaller.appspot.com/bug?extid=6cc93ec9a4035badb85f
<2>  9423    Yes   WARNING in trace_suspend_resume
                   https://syzkaller.appspot.com/bug?extid=99d4fec338b62b703891
<3>  654     Yes   INFO: rcu detected stall in sys_newfstatat (4)
                   https://syzkaller.appspot.com/bug?extid=1c02a56102605204445c
<4>  421     Yes   kernel panic: System is deadlocked on memory (2)
                   https://syzkaller.appspot.com/bug?extid=c61d6962d0b7e698439e
<5>  326     No    INFO: task hung in migrate_pages_batch (4)
                   https://syzkaller.appspot.com/bug?extid=f523acb98cd782b4872e
<6>  202     Yes   INFO: rcu detected stall in sys_unshare (9)
                   https://syzkaller.appspot.com/bug?extid=872bccd9a68c6ba47718
<7>  167     Yes   INFO: rcu detected stall in dentry_kill
                   https://syzkaller.appspot.com/bug?extid=0635dc2e2c3c21a6aa04
<8>  156     Yes   INFO: rcu detected stall in sys_sendmmsg (7)
                   https://syzkaller.appspot.com/bug?extid=53e660acb94e444b9d63
<9>  143     Yes   INFO: rcu detected stall in sys_setsockopt (4)
                   https://syzkaller.appspot.com/bug?extid=6e61d59e9d2150c8492b
<10> 115     Yes   BUG: Bad rss-counter state (6)
                   https://syzkaller.appspot.com/bug?extid=5981772e2b70777a3b01

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.

