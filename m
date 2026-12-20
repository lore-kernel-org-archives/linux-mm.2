Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2789A606A688
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=L/rgZVog
Received: by kanga.kvack.org (Postfix)
	id 9478D6B05B1; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91E8A6B05B3; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EB526B05B1; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 54B2E6B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7DC3B121208
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:21 +0000 (UTC)
X-FDA: 85565682762.28.BD7CE70
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id A08AF180013
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:19 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="L/rgZVog";
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802879;
	b=alhZMa3rzplKNyIzDJfPOqIFWVgHlmeQSFy5ps8LxGbpq8984TPyAdBxS0iHfXoG8buQMz
	H18sv6SedsG0xf8BtKHZ9Yf97DiTov6cIkZxgeVXpNtnzU3uJvBw2Kk55lAZUSHXBatsDq
	ACl53IH9o3JZf/hB/us2C15ItuCb4H8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
	b=6+J0cgvQDPqEUaM9ohZb4gr8FRwERWCTaprjLI8xgAppJcao8rRxlM2qQjfQGK2GM/Stiv
	BMZSok0g6Ton/17ytnpqzTlLpGWNmeuzC95vTNdkiIzcyg6XdtCYry8m5kvCSmEwfDT0/0
	f0yfgt0y3iyAWGBNZlELnF3UJL+Sp4U=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="L/rgZVog";
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso671453f8f.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802878; x=1798407678; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=L/rgZVog7jum6D+x6p1celJpZPjg2qDVs+R4z0zLrt5qdoQuMsiEPXwKT0iBh4kV90
         c7/EhBLTei8MVTg8fLMcEPO5zhac1bkCTPH52lMm8sMEKVVh8PtIj56bd3WDF1vVFN2e
         Y4QuHN0lOP7Ga9iMr2XSKt5QKtLXsfGawk5AI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802878; x=1798407678;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=feFjW8qZj9eCHjtOxlOftSi3U6zZdzkI4OVxp7ol+SkqMtmBndYcuL7P7VKRpPgb9K
         D9mKMzgP0uw4zAYN47tDeumKzHLUueAMBosG48YW/mMHq8U6RWZvrGxGl2zB6B++flIG
         5ZtLN9Wmq5HYyiRBEhXWMs/bj10gGHHBxeCByRLGJjAXFYszDXTknoOQ0wLgTnEnSGBG
         7qjOhjCrldb7RNN3REvv9wFB9UKhQfWH+26L8XaUH2nDexTAJuhMe7TB9Kx4eDxyhION
         qSWbq4jrEvkQe0Edj/h4pfE/ugS3/7U/DQQayxYPx3TMzHnSf4UBFeXnpxPFtEZCkmPy
         kJZg==
X-Forwarded-Encrypted: i=1; AL+hErFAayjvpB4mACB9cNmMxw0UHLwZV+GkkrHG/CFH83nI+gjCKPKn7lTcICzup0TLRZRmLzuxrPRqRA==@kvack.org
X-Gm-Message-State: AB4q+uGHeKy39cfuMn3Fs803Mbvh730UND6GPXMoxsI+TlwDCvkpQnon
	IE/jKhyni1dxIZLuyPysiRclLFPtM5UJsId4fbcQ3saBG0dAQW5M0VNTm+r5IM0iRBoPa2pj+D3
	n6fUR59z+Xebz1d0=
X-Gm-Gg: AZFdTZfXgSbqNesZcYxHkL/5TKyspWFqxDgS7do4Rb3GaBSSdrbywiZdhjvASS4STtT
	UBAvZ+4QcuxEEz0eio48A98SMSvz6Vch45Dicuy2whVPhBUuMxU7jiQ0wF7O1bH+DzAUC7B9LkM
	Gx/m26WrbMXo9TPCO6X5P350VX2fbPQSYHlwTN9Nz/Jn/HbJAmJ24/YE9Bp+8xuPohmRzKqeqq8
	tup1Gx/KON0eEQXdtbwBb5epRR9J3MEdOXOU6tmkemK6LOMupVH1WYExgu5wNFOkI2IW6+YALQ9
	MEgXDrQDBqFlaYe1mYDaRPfVXLZF/wSsa+heKCc6b4a/UJG2nVd9tVfjs24Umx/AeKf6K6Pf4pZ
	2xczAEIVbFQ5euceXMUeA7EKt9t77jOtz2wNmSmzUN5kdRGXMh19dJ67NwitlS7mzowT/dsp6O3
	EvF1VlOE91ghJRdX+Zjooz2iRa7ZICdBk1a+Z4i7iApHoZcGgurpWb6Xhu2rzuSbHPJIOZzjjpD
	2EKB4SPqgq82lM/mNsXyA4N1+SrRaZsl1kbQM6vHGtyT9xMjjIRA6fSiyT2XXbVzFPAncIe238t
	stvjhT6BOVKFsQgSCVb2mLHgDSErNRuPnuZOuRK6UXHO8Ckx4sJHJDzQQlSPsoM1pvr5eGCdQsw
	QeCxHPHANegGu1Jf7/a4jYAWqJH8tvYTbFLUwu84BP96COxTVzaiRQPB5XiR7kNKp7NBJuL2Ben
	zFdNjYR+DRmHmsOh0i72D/NGKXyk9pJdLQR1icmNHYTKyO+0aoQeXgypafDL+CMnd0xcq3jfntv
	zahUY3WNtJmdLNrs0rEPXXxXotFuKDqw8N39RQPfFs=
X-Received: by 2002:a05:6000:41dd:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4eef68d0712mr8061585f8f.13.1797802877387;
        Sun, 20 Dec 2026 13:41:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12905420f8f.53.2026.12.20.13.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:14 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A08AF180013
X-Rspam-User:
X-Stat-Signature: j3ake5muaggdyff7oq5xxnbpwdmpad6e
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797802879-795210
X-HE-Meta: U2FsdGVkX1/JJ/cIoC9CdPm+h5AOyQv+FwqiJH7+nsqfXIQcwN1W/K41aPa55c4/aOWrQ332Zd3/xfDk5KT0wNLqg0dUFdWskSWBfWX2J/ykBRgTkRxk9+qEyytts65arH2Z6+0bkJKS7xHTr4EPmag+O+KwgLJ80iymWgr7ZXFhwaOk/hAHkBBkdPx2JTPZNXrQ0hDXT+JwpLvJuFllpinAqEkdc5mV4VbHMWWVNXP/HtY7SrPfKx6uTxEE5FgFLQLeMw5gFVnPeYxMd2Bx1/jJOSuZq7eA+LxWp4g2hdzeyBWjlJBAABpdcns9RUt+Q+BaZNraMad738DKLZsp4hNjEcL7BDd2DEMlp24ytfeRxlp1NBEuvYkTLhsoJtobAwjQXk0bUwm85ScLl8WdoReUCrwaNmlGLDNoipsCR5a9C2F25Fcf1l7C6VU2Lm74/ewvxzXEp68zchE7NILoh+6j3Mq7MQyb+Pm+nybMGwYsSZaYi6/nn6ywQAMUzIS52FVQWyvD7lqKL/3roqr/IT9sfmd/gQIPIzyhzHZ+ntaASFDLN+I94OLCAFziNS1Xmuj38vH8H/UpSWBcdKdZw6uOyAi6lyyQjBH/8bRQF1EJ7LOpQekKARUUK/LmtFDXH+4fITJjjAUzTiduXzvSI9TjrEWc0cbY9kHF72O5XXReuNSQLUzy2jAmsXdMtXna2FSD6mm+MQo3MAW5tdhB8U6XLsMi0vGnrj4DqL/DyR/FlDHKsi0E3uFQilIi9wln4MgAbWUEN654TDZz9RGIbbfWFhNyvrUeN2eFlAlrN9NMFZG1ijrho5H3aqWGdAu+EKZyS2piOfT8a+QPMmWgU+KO3goPbm5fSvZ694fWyp2e3LpLrVk9+jS2JMbWafAYuGn/WRr3DQySma4yFWSbd6WQdfLQEfSY1/KrORq36UaDkO1WSuvl/2y7hgXNbBWn4OcGhkGRQVn/P58xtSa
 DkmYAJSX
 9Xb9+xtgMqgs3CXra6xrmkFeHfC2ffpmobOuGNn+eWEnU36b0uscTuTwc75HAxWW/ag8Pk0IJE649XLmOGZGIkiUycLNBKnR6XhcN24Rzj8e7dnIhnBwQcuArkYahR0cTDsK6/c/5J6AdDYHU4k+0qsyuLqIFazTaOenUDvk8y0nldju87OJIzLKX2qKce/x6DfnsQMfBv3k+wsrlo6g1O30Q6pygZlBd3ctc1wk2cZAb9z0DF0geDfYhAMuEXuo39txvCYoscyY7ui8IIylD5BmS6bDgpS/93OLRk8NnzO6BzN4ycof5RTES88sYvHdlD9g/Zrbf0ORo9mjotDOqMTudiHlfrF56sx8ImHzq8MoZPvZZhbnMXNeDcuplmuhQ9RuVg79HSfFpDShn3v/luoNDO0UvLldrQAVZ4/Ezw5KXpoWB3uHp4IS4ozDrbCyfgOlp3XsvSTidHw8dOzgoJDzNBFvqIBgCkxOwcaidX9yH3zx1GnJXfE9PFURPaq3pzOx+u30r7O1EPADrissAx9CL0cpS/0C0yHXYyena4b8a6P0YD3u/pohGkkz0Xc5ufLeMu3cDILIzFQE/FSIVs8hEU+k0Pi3v+XAL6n9UPrWrewQJR9TCCuZNNViVsQvMDr8kgPVnAcZlOklmzlk+mH7b3nEVxohCc/Cg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At Meta, we are moving towards using live update on hypervisors whose
VMs can't be migrated away first. We also want to preserve service fd
stores across systemctl kexec.

Our kernel rollout is driven by health checks from each host. For
example, an increase in rejected handovers or retrieval failures may be
a reason to stop a rollout, and the sequence number helps us understand
what is happening on which hosts. The series exposes:

- whether the new kernel accepted the incoming handover
- how much of the preserved memory has been restored
- whether LUO could give back the state that userspace handed over

We expose these in sysfs so the collector can read them without opening
/dev/liveupdate, which starts deserialisation, or depending on debugfs
or the kernel log.

I also noticed that the incoming kexec metadata page stays reserved
after boot, so free it once its contents have been copied.

v3:

- Move the LUO files from the misc device to
  /sys/kernel/liveupdate/incoming/, set up in luo_sysfs.c (Pasha, Mike)
- Split the LUO sysfs patch into the sysfs plumbing with incoming/state and
  the session and file counters (Mike)
- Give sessions and files a directory each inside incoming/ (Mike)
- Mention sysfs in the subjects, use the imperative and take the
  liveupdate.rst wording (Mike)
- Start the KHO state as "none", set it to "failed" in kho_populate() and
  only to "revived" in kho_memory_init() (Mike)
- Keep preserved_size when the preserved memory walk fails, and drop the
  casts in the size helpers (Mike)
- Say in the ABI that memory used in place, such as a reserve_mem region,
  never counts as restored
- Use liveupdate@lists.linux.dev as the contact in the ABI files (Pasha)

v2:

- Rebase onto the current liveupdate next
- Free the metadata page without reordering kho_init(), now that
  kho/in/sub_fdts is gone (Pasha)
- Drop the Fixes tag from the metadata page patch (Pasha)
- Drop the bootmem size patch and its selftest (Pratyush)
- Move the KHO files to /sys/kernel/kho/incoming/, set up by KHO in
  kho_sysfs.c, so kexec_core.c is no longer touched (Mike)

v2: https://lore.kernel.org/r/cover.1795857773.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794383544.git.chris@chrisdown.name

Chris Down (8):
  kho: reclaim the metadata page left reserved after kexec
  liveupdate: expose incoming session state in sysfs
  liveupdate: add sysfs counters for incoming sessions and files
  selftests/liveupdate: catch incorrect file accounting across kexec
  kho: expose handover status in sysfs
  kho: report how much handover memory is preserved and restored
  liveupdate: expose the sequence number for consecutive live updates
  selftests/liveupdate: check handover revival, sequence and memory
    stats

 Documentation/ABI/testing/sysfs-kernel-kho    |  27 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  56 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 kernel/liveupdate/Makefile                    |   6 +-
 kernel/liveupdate/kho_core.c                  |  34 +++
 kernel/liveupdate/kho_internal.h              |  10 +
 kernel/liveupdate/kho_sysfs.c                 |  70 +++++
 kernel/liveupdate/luo_core.c                  |   7 +
 kernel/liveupdate/luo_file.c                  |  16 +-
 kernel/liveupdate/luo_internal.h              |  42 +++
 kernel/liveupdate/luo_session.c               |   7 +
 kernel/liveupdate/luo_sysfs.c                 | 122 +++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 258 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 19 files changed, 682 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.56.1


