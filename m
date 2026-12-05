Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E9CC606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 10:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9S+zT3C
Received: by kanga.kvack.org (Postfix)
	id 318726B05B2; Sat,  5 Dec 2026 05:56:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C9A46B05B3; Sat,  5 Dec 2026 05:56:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B86E6B05B4; Sat,  5 Dec 2026 05:56:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E0DB76B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:55:59 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 77D481A05E5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:55:59 +0000 (UTC)
X-FDA: 85509624438.10.57C0520
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf01.hostedemail.com (Postfix) with ESMTP id 99F4D4000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:55:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v9S+zT3C;
	spf=pass (imf01.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796468157;
	b=rVKkYhFFe+xOYyKZZZbkg2icUIonFT6zRFyDyoNa2k2oDvbwOm3Wwyb2vf2v3Yp7Q9tj69
	1KxEyf/5nvCs4FjmchMbZlIJzWdAbhnKFgF5Hfc8hI4T/4Br0Z7bRiBlJs0JnR2mzFoL5L
	C97ovCbnFHwLD9/RQWWeRKx4RELjgFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796468157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
	b=EYWz9j0Tym+sriDh2WxA1xTtE3JPFUUnN2Fwy+GoHG1Qv+/uNstB2CzJCbxSphLhV0AKEi
	d1Lu1vTksb+73UciJztP1AmZ5k1nT9QcvOYen4X8ZyEk9c5iDRcZBKRO2r9EL5bq5oBcPa
	/g6pX09Gs/+szo6CFcOsLEJVU1//p0Q=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v9S+zT3C;
	spf=pass (imf01.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so2538973eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 02:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468156; x=1797072956; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=v9S+zT3CnocJa7PLuO9tUuGKMfHFVEkXvks03ga6tsWhMmoIbPpf/1aaTz5Ym5FI1L
         yqANyOnivqyWgPHS/1YtgcQz/kMsoqGcYSvX7NkeZ/hiKMOgj3rtegbKGgumQppikn9m
         ocw5pzlH0URU0slVdAKrCNtBQWZmfZ+bSkNcNpyUlfddoNoTEQAU4bPcBb7a7oYteWVW
         nzSxa4II67DvdEYLRrkdojY3kjUaX9rQ9BzwQh6/6wxASM33TFMRu0Zd7L1cVRsSVLrU
         aP2Sg9178TvJBIR8n9oBcfZRqdBq17+VjPeFWZ6bypTYqn38eONipIBTzNqswrPR2kGz
         1HXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468156; x=1797072956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=sR7qJS1K8ejhSSrX0aANDwIRHaafHnWAo0gwHynECpt+F2MZL67Ff1B9pPH2rMf49o
         9R/DHhdIl+QbOhc4Ms/vGnzZ4CJbPQtbnPfxjZltUdH65/CMWR5xqAkfH4Qy6R8C3Jqp
         wzDHP/p9hBeQT1yfzlT0nyZFeAkOirpLZg6QkENwVQFPoMHs7vxPHgvJFEnxwCaOvmvl
         Elk5eUckOPRr1pJEWAq3FZLDnd4DFsjj3yF+ru63FUi1crsQImupvR3ghBx0pHtzveHJ
         8B6iTLKEV/sDnzKNzJ+qoZgAc3i/+G9llr8N6OmYxrzfKbL+1TFey6ehq83m7dJ0v97W
         qflQ==
X-Forwarded-Encrypted: i=1; AL+hErGFg+fwq2+D8AoyZZV7ziHuBEw3VIE2QkUk0xaM+a49t/CpsUbTc6N5K9Q5J2YwxoryZLsDWHhQ7g==@kvack.org
X-Gm-Message-State: AB4q+uHQXmlTbmSRQ9Vd2n0v/aSALWk3ZhOyLpdCZumviALSDYd4p5rf
	uBO+fMdEfgyF6OIW4whldADqroSFTQPEcMmv0GUK8Lf3u4Q3yjfogCjt
X-Gm-Gg: AZFdTZfpgRpBuih2w0nBXxdNxqGbZnYN4so+TvtEatfAntxa+U+tKQYUfkHPF8l+ciK
	YL3K+YVmwO0u23aCYgATVYCQ2YFM4qTHFm6MYfSmRLxmLFaicoE9p0a6erc4SwoagQ6+ajnV/H4
	MpeQhXTp6C3bmSmOyEqnZmLcXmkPTB5vlPcKZQcQTfmXFyWf2iiAim1b2sLslBxeQ2Bwq5/gdqj
	7EinWPYZvY9kPHIVlEhwJewvx1ME6xwskpmvx7VspaLlvk8rf7GOUREKFNrx3MDoqqve8+FGclH
	a/2KummDNFDigkL7zE727OvtwYHpWAv392cbMZz8qfMbUesWtaYOWyRafNaAvUy8Gsia/omPlrX
	VMKOFFEAv2NYug18Gw3T+fqx9UqdoUCXHIeAZNGOhk6hOhUXwvFGtbdn8xkgNZ9u/KuF3U3U5at
	jgwTfAoiEaGkjUbx6ALhU1pPlYZ82lMi7vFxXxJhSFQufP6GGwXLse69P+O1J4nZvKomtytv5ji
	aCY3vq81GF8cvmJ7WnPuKOp34PelyFhUt4xeB0iOI1o2iFYELFkOKRw321Hc1aVvS02fXsnZWgd
	gKX0OWKDNIRdZAtHV21yX49x+kdkjcDUdNfKNLXx9Ah/jJkUX+JbaeLI9uvUCs2KVH30THYohGd
	WnSrDQ8ZvsGg=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr4326726eec.0.1796468155986;
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:45 +0000
Message-ID: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1h9mijr3udy5f9mxg8zhbesk5tu17pk1
X-Rspam-User:
X-Rspamd-Queue-Id: 99F4D4000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796468157-641410
X-HE-Meta: U2FsdGVkX1+MTuiagQqrtPPNThUmrGQ3jzKximSmxI/mqh51vbiI8Hel6lgjNisQtMif22UV10sG3plt35Gtx+3X5SeI/F9yKsCui2d5znuAlK0JIE1QLAmG3zrvPp9wLf48HiC+7laH4+aG1FN1VNdhW1QNDjJ2ZfE9xX1TKlw2oUXn9eyIrnuheRAqHkbTuACzpT9TplBCm8vY2elZMifs2+wdSVNdQBFkGqUT+ZnpaGkn9FXbtCTN80C/MyhKKbvVY2SKGPLUnmS9LdkzQ0a/O9N3Q9OmZyBieqrUOwHbax4fN7cKfEA0rHR4+6FVjSMEBQ1AMBFlG/xrDRe/Y0ZmAC/1Nx7fJ7batFxiDSBnmp8LIlz11yQkgLLbZQF1/D4CeWC7OC2dCAlRRyu7OsD0vEBQFO9+HLFVv4+YyjmcWiEO13f7rJMx9moR3uvdF0MW1x0vp7Mfo5ESEVDaqolCDnRIU6FefHcQij/xVGrQ6fhUtoNKcDhLH6LxO2Dapmze3rwOn5qbVRgrU6kQDBgemV6KEE+0CUwsBygt/lwh35HUP480by8g26lAX8AIkdyMHNeO9PsMzWXCXLtCKePf/3xRsR8FaicyVcTPI8J4VzqDECWiMb9GRinqQIQ+5Bl4t9799wkUM3Skt98uv4SsKDjTWuzuuWC9bVKFtNz3J1m1TAfUBbffzIWEcVLabLWMrnwnr+CTSQpt6HmmWUYkkw95qktnoElHEtWnEu4PCtVrm+NgQ3JozLD8yhOpRfQwE5molZhBFKYeDQpime+72Z6sVU3elSfd79YTA9Y6UxL8K1LuH2Bh+zWDfQqNMxTmF1OLvBhpwUUcumczS+55GwKgHBBABsu/acD+I+jXovtjfR0vPwBz4I3ihsIZ0RCwaFdO3jPUoXnJsvZxxCkfpRHnIrhY87paOH5p8CjEC0Ack0gqaB5r24HuhJkV+knkqZTVo1Ll7iKB/PZ
 all80c3l
 1QMisJjtGGky1KN8tVlUsiHubbwOIyL6r2SvvCAutFnF8pfPouPeof25G2GAl8fJLP4dira3vBaaGYMLwoBZ0aQpNhsM9hCO8iYAQJx+1rbIsRsQFO3RqZR+C4DBe8P20BKEZgBYFIXz5sDRXq5UKAGtmew2wp/fR5yKq8u6xMbCeOTT5ttn3whtCDjth7m+EQX8ke4+bD4wNo5qBsppEqBcZthU6jNyVTITFWNx8UhOBMj8e8ufs9Frz4FM6keuTl1blmWR75V2LBetCamK0Wv2Avyw1UdZEestD61k6LJXpnlsqnOztxeYh7FjkeiehwIwtRGChGNLkLbBR2s2I+kPog4ieZQXS2BNxu+yHqh75hX+Io0snad32htoH7ETqJPYrrtKVMfEqKQUu3CazDJnsOKBPR6WHRNNGNK8Ey7Zq3/HX/duBei2MHix33Zdy/qYdHOn4S/OyI+hLcOGLrrjZkPQi+8pIISCeYOGS8WdmgBf5fwi3kTV1VmWtbOTOsE7pY2TjBjIOKc1JXL1InXn7ce+lYtpxM2CQTwPNZgCJrvKyNsFVHPfeUNNbyp/4RC6+XTBD2PijwozqiEYfCpf9JFr7blSI5tX0DyJiFeXt280N7WlUkB3XZRMi5qQHmKVl9e8bSqqWY/YsXWLMo/MSGADJYmLNhh2CsrXhq1F6q9ZRiEzHpCNIGu70nIN27Dc6yLv3DXtbN7DJDeEEbRXi0pOqFObcU92rlmD6wnJAVdbDdJsFCX9fvsgTilzu5FNG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under MDWE, a program whose PT_GNU_STACK has PF_X still gets a writable
and executable stack at execve(). Patch 1 drops VM_EXEC there, and
patch 2 adds a test.

Failing the exec is the other choice, and the one Kees Cook suggested
for such programs on the RFC that led to MDWE [1]. I chose to drop
VM_EXEC because the marking can be an accident, and today such a
program runs under MDWE unless it creates threads with glibc. The cost
is that a program that runs code from its stack gets SIGSEGV instead of
failing to start. I can switch to failing the exec.

Patch 1 leaves the arch default alone, so a program without
PT_GNU_STACK can still get an executable stack where that is the
default. "mm/vma: make brk mappings non-executable under MDWE" [2] in
mm-unstable drops VM_EXEC for brk() in that case too. I can do the same
for the stack.

Tested on mm-unstable in an x86_64 KVM guest: under MDWE, the stack of
a -z execstack program goes from rwxp to rw-p, and the new test cases
under MDWE fail without patch 1 and pass with it.

[1] https://lore.kernel.org/all/202204200952.F2B1F58D6B@keescook/
[2] https://patch.msgid.link/20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  exec: don't honor PT_GNU_STACK PF_X under MDWE
  selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE

 fs/exec.c                                   | 17 ++++++--
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 4 files changed, 103 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c


base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.53.0


