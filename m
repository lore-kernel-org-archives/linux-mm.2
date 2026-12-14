Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B4ED606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMtZbYG3
Received: by kanga.kvack.org (Postfix)
	id 5AA4C6B05B3; Sun, 13 Dec 2026 23:19:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 554476B05B4; Sun, 13 Dec 2026 23:19:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 443476B05B5; Sun, 13 Dec 2026 23:19:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C9FD16B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:19:31 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3DDEC40251
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:31 +0000 (UTC)
X-FDA: 85541284542.29.17E1BF5
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8243A1C0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:29 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rMtZbYG3;
	spf=pass (imf18.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797221969;
	b=xTMnOT3uq+BsB1KRYw9IRpTQfV0+tBrFzoJgojVCyssvvxVkAy3pVDRo4Pa4/2DcDlzkq4
	/6L1vfdrpqXDZ1tirJ40w2RLslV9q55PuZBAzqgzQ0CnrgEOVXn7ObF4Ri6xNlqzPXlPtx
	m0baGuU7MPSqxF98TEYinweqzIejb70=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797221969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
	b=oziaba789ofXGTVeW7KSu53aIlox9FpkkUXewodUFr+XcE+XAfQPALmvDQHisgXVV0T9Zh
	8AiyQmE4RCX2K0c5yF12a3z49hfYNWqRHnWiYwKx5+1eCDXzZqw45MpJjUYiEISb8Q5vOl
	vDqubm++pHIaxfUm241jMWKfLFWDgGo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rMtZbYG3;
	spf=pass (imf18.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f4b1592265so7020245ad.3
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221968; x=1797826768; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=rMtZbYG3EX2OPM97gg3TmDboJKkM4x1eMuT8pEq9AXUwCh/zOJbdglZQA2Wpu0ZxUl
         QPQnoDx2SJq1EhMemfLX/QEIWYVr1LfUr5cmJSAaHT6m2ui/RO8mtOf4rGB9UO1Bt3OT
         WBJLRS83DKr8jAar+moHwzVZgC2fk26ekOoorsQVA3kadATs2yc4rRTYfYfiGivsOIO0
         il2fKNSLTlatM6ytRulQau6oFXuZT5e5Tmm8PRwAy1VDRrZEiyv4q9yA5GHg6BAzqiRr
         a9rEch3/240M37GjdXaigtCVs6rzrOq6aqkIcmhD/qE6TEAZo9DbkBdTSO2O03hOZOHa
         59iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221968; x=1797826768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=r81cpMPtR3dZaXFYxYk5kWVOjnC0dJZ/jWbP8t52sxhirEru18gkIoTG4e+f9iMvlk
         cOU73Och7CffkLUU3NUcDTTol6f6MkEVmzbrClBFE7ZngqCmTXK9SB1kNMyRk7LC69Xl
         21XxoAB5CewCg/HQoqrDDBt5BeBXQQ1IpHGKNXzyEEG2AzUmVi7h/nF+R1As07GjEWZz
         x1prAaZf2QUPrtP1uH9DyXLB3zcN7pRVM7GC33GbHvO9ijIVqkNWZVGeEfC32uQYfMM1
         bwJrSDxhuQE5E7sj83lpOetnEr6ohx366soAsbUM2WHSgBEQsTDgGEI+HgfqB7qbi6ov
         TPQA==
X-Forwarded-Encrypted: i=1; AL+hErE2+EQTUXyIrqigJHQZkOKDi2HE0rkT4s/XV+UUq7FKbSfwevvnkXzt+noJlwZw3PoyH6veMTZwbA==@kvack.org
X-Gm-Message-State: AB4q+uGCqowzLIRL8auDBWHPiHDzwL989TRJ928blcMMdM9sdKMZf/DA
	mzR3r9pRwwWcS48XOWGs0JtJ4P7xn2xAFK7wPo8L1PNuoj+uj8PjpQ1S
X-Gm-Gg: AZFdTZd/cKUHMO6ZGwRhPO4j3ppWlf+LaEkd4tPQWTEwVD5MJfptWQpRWaLbFVVJTIP
	KLz5Q8Cuai9A57RUNcM90a08AwWwc2kZ1UDtMcvuwh9lbGnad1Y7P/fpk4k+1RXTLXqd5O4rB8s
	PyN4S3vrUmFd4mrCODHIoCt3m5sxn9JK6QdBbs8+mJ1VAlJXsbJ+wKrt47kf+9jmxSjZidXnZS6
	zc8tRp2GRwHO2EgCcBigAiqFnHBzlx6OeXDoXElo+Gv4/ksvF9KHBdUDrqxxAeD/+bOPuImfs5Q
	2q48A5lpVQqcvBX739MCPAimsE5k3rkklD0zEZQHCxuirTT+w5tB28oHymjoajmnc6CQEEiK1RN
	0j7k6cvxBBm4evCUruG5tJT+8QUoDbON/LsLS0tWlvmCSC8wPSWFAxueB2TyYoIL899lpLMLNo4
	ga0wURgySK+qzqaCDYWF/IXUJdqIkoX0FYp622BoazNv3624mrxDI26xNb7ov0A7EcazVw5l+Rh
	eMPsRGsQO+SAnoaIhPwj/0Nm6E7ucZASWa1dQxPodq73IGfKy0jeF+xHFXwn+zYCxUE5HafuNVp
	lP3wBhwP2tzAQY7eEiGBQYzufqP8WX8eBGxCxGqd3gPuI+KS/3Cvw0MZg9AzadxGb0MfgmOC7Ew
	Y34S1favwnd1zclXfWwyrEvvlRadEBo6z96KufHLbkP0PPyqTNxNLmWiRynQHq0c6Fg==
X-Received: by 2002:a17:903:3c67:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f49f544f80mr41693045ad.34.1797221968199;
        Sun, 13 Dec 2026 20:19:28 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:27 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:15 +0530
Message-ID: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8243A1C0009
X-Stat-Signature: jy9ynzh9b31ewt59cwdbuswd6mkszxxu
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797221969-749627
X-HE-Meta: U2FsdGVkX18YYt2C8NpKM/HinHHZSzgV3VpXGONrfbiUNZkASQGffBSysYsWbTOwxDuKpi41hj5+gfFT1MvKHQ3vJ9cInvGxGW0anou9h2We9EAVVFYXZC5zkQ8HE4XHR2z3yEYTV/iCzLEKoqrVUYLy/Qu1iqqEHSHBaRfj0IfvcqtOGOAaDsJhZrR4bEChGOcDxSog8zcm8+Jp6iV36dnlFSy2M8eqdjsKDMx9YQ81In7xHDxiOnvEr4FwJmKxCc3BUVBfUWyjujXB0jopdfAszbU6xZTllczR7B73b7wYLXHxkxEMtNjsT3qriA/4YppoUskCZR/E6dxtit7M7kPSyZThMRJ09g9nft5wCTevtWx/RETzQ1XaZa01K8RjCFPO/NQuhmFEi4sO8IUahs3ZKi/pTvuSG87F4LZTmqA44xiKbAv7PFQTzCjKjlRh1pWAL4P5cKJ1vFHUu9T8g6VtiAIqM2iOsEyWr6KiOZjHVWJCY8/8PSOwii4HdrJC48oV1tzi/U7yHPFvy+tjxv6YlxDj4TLXC2KfPTl75Y2vjBWkE+gYipgs7BsXCk2KDrkzpxmB/z7Rb1zz+DRsJgX70YLRCNPMTrMpWbhMNXKEJoYnqPMxAEydloGgo2nF2VNg7PM86mI5KUsoiNRWurSTYvKUf7oeCDKGd4oFFCFedlfipfYe9hEOOCbgYvvIHoxh4Eb37OWrTz9tIpFd0DdUbdzK8+kVMUPNu/uRo0fhxSYxvDghwx3SHJTl3X0+op2uEhD/AFiNxKBdsPZxDAdgrDG20sHgUOLvQzHWgIk7BdLM/1L5w21C/lKFpxwpozPguaLsH56hwQ7sKJkad5C72ybu9fPEZD5JsR78T8vA55w84t8H1pdXYJVkFd2PeM7pnKxZob1KauHTJMAmQ/CHiLC8yKYJ2zhHFKDsMP/uGX9aP/QuVaXcvZMDM/92nGNX5Ap4MqQqGgq+Aky
 QtPhFR8B
 aj95inZa/c9k9Nnbbc/OCi1QRudItifhKAnHzb3zNRnPime27HKgoVfaZoY9LgA8KqE/u/QuhpDN1Xn/Abyt2ekrmlbkhPQK3ytk4m+25PHl+S+bsYAd23F4WSOMezyQv83zpXOAHZ35isk2ba5qhFm5U6XAZzFxhj/DK8HzXFNXlen/b5oCtjysPE8yzb/tfVSx0ZT/+am9URPjOl+nPaSFcoejK4Ak8SM6g8sjGJjz9iRv+GOn9qgmGhTZivE8KICHtWX3MbyvRoVepWsJOmnO+NDF9sU0uSKna8gkqnIXmXiXfZKriKlHr1MHRZnxnkAnxRWtTIqzMjjuFZYPrUUr/Dcz8E6rYL+oBhV9wcfzX6enDq1mJi+gZdsYyHumJdhsjxoIRcPuhUCNw9crySaIkwQio6Op7z9x+2Z+F98o5N6DCBx67wD9T1cUBXCcXLnTVNBC2kfmuBQTj3H5PbdZWL50cRQtiCHqXrPxMlUMEKf9Kwx3hqZJMD9Vmg7QuP+X+siZFI4UFuQvUbo/D0T+nK9l/U/7xzx4h8Qq4QzSmeC8/C8VKfaoosBKo93OyDkcmn6HK88seuvbGYyu+ymVxFAms9qd3H3aH0Pw+rgUIJmABAm9JyiyLAR2o9ErLLC3SzEkuTIBX0zekd0F+HMKMModRKDglMPExdaGtgtSacLRLJHzgIc6llOsUFj6/gaBnXgZZCsNNOZ7K6LsSFEhiNQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__page_cache_alloc() is slated for removal [1], and its only callers
left are the two page allocations of ceph_pagelist. Patch 1 switches
them to alloc_page(). That also fixes their accounting with
CONFIG_MEM_ALLOC_PROFILING: today they are booked to a line of
pagemap.h (the /proc/allocinfo lines before and after are in the
patch). Patch 2 removes the function.

David Howells's ceph-iter work removes ceph_pagelist altogether [2].
This does not get in its way (it changes two lines that work deletes)
and lets __page_cache_alloc() go without waiting for it.

Patch 2 depends on patch 1. Both could go through the ceph tree with
an ack from the page cache side, or patch 2 can follow through mm once
patch 1 is in; whichever you prefer.

Based on v7.4-rc7. The patches also apply to the ceph testing branch,
mm-unstable and next-20261211 as of today, and none of those trees has
another user of __page_cache_alloc().

Testing (x86_64, GCC 15.2 and Clang 23.1):
- defconfig with CEPH_LIB and MEM_ALLOC_PROFILING builds without
  warnings after each patch, and the GCC kernels boot in QEMU.
- ceph_pagelist was exercised with a small test module (reserve,
  append, read back, release): /proc/allocinfo shows the pages at the
  two call sites, and at zero again after the release.
- allmodconfig with W=1, libceph as a module and built in: net/ceph/,
  fs/ceph/, drivers/block/rbd.o, mm/filemap.o and mm/readahead.o build
  without warnings, before and after.
- arm64 defconfig with Clang: the touched objects build.

Not tested: a Ceph cluster, other architectures, a whole allmodconfig
build. The test module is about 90 lines; I can send it if it is useful.

[1] https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu
[2] https://lore.kernel.org/20250313233341.1675324-21-dhowells@redhat.com

Aditya Merchant (2):
  libceph: use alloc_page() for ceph_pagelist pages
  mm: remove __page_cache_alloc()

 include/linux/pagemap.h | 5 -----
 net/ceph/pagelist.c     | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0


