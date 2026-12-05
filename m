Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91C89606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlcDz9dI
Received: by kanga.kvack.org (Postfix)
	id 73C5D6B05B3; Sat,  5 Dec 2026 12:17:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ECDB6B05B4; Sat,  5 Dec 2026 12:17:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 601FB6B05B5; Sat,  5 Dec 2026 12:17:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 404246B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:17:45 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C1102A8009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:17:44 +0000 (UTC)
X-FDA: 85510586448.23.C29210C
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf08.hostedemail.com (Postfix) with ESMTP id E3582160008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:17:42 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JlcDz9dI;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491063;
	b=WQ9FlgL0MnNCb6Ib3+M8wMI71PraOexV7sQ9MmVQ4HlaQ//iKayqytsHtTcI3mQ7VioHC9
	On0b5jb3hq3SwLrXDKopO7N2oT8cgD8Xb89d2nFdf0x5aoTGzObOuJD8Kz/zMTLOpCXNA+
	rh4xzfmfoADFd/1g2/B4zzCo14bdnMk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
	b=HoO9l3R+GW7yi1eNp1KrSsGQ23jq7mjcCtOKMozasHQZpivBwN1cejIJJmDKWzdXcd1iAd
	gOANPQDAGKY7mrqdPkughgk/unmHy4S6Umm8CYlaHG6u39+9k2sH81ABrpYVxoX0DhwWf1
	yj25ORgwzvtlLZ4aOJYAp3m+FUh5EhM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JlcDz9dI;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso571335a91.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 09:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491062; x=1797095862; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=JlcDz9dIWZ+va8+/3JGbeUYPJ9skCxgoFD4KJ8RnjWX96oBjKBifn66OtAE/6tUli6
         /4glAOyGAECpBkjsD4ZimQg1xBEUsN4DIFgNDiCc41zx9KlKJ89z22l2Ovp0zZTwULoy
         3/JXaphiygg0F/6ooiG1FoMgFqx+EEAw3xI3SlvZVw+ym6WXFuEQUJJdc0PsTlpDU+eO
         CWsoyGQm2Sjm/saF+GJINCYqs6ODIaT8Jnwbqvk/X/bLQM96K0R0LiI6jwmDjnn320v9
         0sLpKMbOZWHVzgiABQLLBLJ83Iz1TmRcoBaHdhSh/D8bJ/fuyOfxfxUPcr+efRPbF/d6
         2JhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491062; x=1797095862;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=kAZkibjXkD0LXwsNoBYDfcaZrnH9nezfrpnwDAlwjW37+3FAk/iCU05ZvGRtzuRVUw
         LOg7RRscpo+fXmZbE9n0xo6fJPcL8KxvCtThAebI/yho7ADV2WBqEosXcPoVz6rt8Dwo
         Y4b7RgsI3U1/RiQTX/rE5Bp3J8QDayWtfCXIDsZk16pli7GBAVYM4gk8c/1t2ANiK9Pe
         K0i572Z9HaNEJV45rbnsLZad/8yl/HgBwit90ty+9mXmnpYIVHO+nzwdWqiGgWerf4dy
         mqDui3OHR1st4fiq9QvtvbijU/wsM8rmkiVAsXPd5On6MeRuWQvotlT5iqZh0hrrQ1IY
         nfMw==
X-Forwarded-Encrypted: i=1; AL+hErHOXpq0LqqpsmyEkhx5nD6hxFtMowaQm5CQ/W4LIDV3Z9eJNoVddJNaco/SFCY+mHnsBJRVM7ddWQ==@kvack.org
X-Gm-Message-State: AB4q+uGnJdNWod99pRCxYZ07f1MBm+eyWsfu41QW/O0EARTRu9LpDwE4
	FhW/+tbP7qSyu9XO+wLFegPbLV0nsehIvwhyjvZNP1R/VWGtdDmKtPtc
X-Gm-Gg: AZFdTZemJAvoMbP+dBfJ4YW/kiPk2C1Icqxjw6e8Q277Cdbt/y3FLtJT8KD5NrTu5Kp
	R/xZorXcZAIrlAfpepDUCrUMrlpjP9LiXXgYSI5354A56V8c2p3YM316BT9JJgvqTUxRAvRUVmX
	UIOl8r8JSoqQFUaX5PYmVc0QCVXzPgOygIAp9kIpcq64oEgY3P4zXkH3s7w4L6J36CIG2rdyGfo
	G+nswfOSMZfPTHIH6eihcZrbFVjTYnTp7QgFJb5kSW3jrXTuk/QMMOu+f3cQlrYQAuP1/0GPVgb
	5r92TFRl+Mo61XjKMpzmLtqLt/PQ5b2KwPiSHHlZZGd/XoII1POzh6YPHndggGF2TpAW5l6qwL+
	ogJVq5u+wTin9RWoBK7GkIbIgdTeO15tRHOPx55bkWQnanBdoNtFY2oRge7y5QZN50S3d1dRzQ6
	vyMY72miobfiYv7Km9aABq6yAi6cY3/YjKRYltU8FrHRl6fr0+NgpRljdFpOwbxxx6nHVWdFwHh
	W4BfXg1RLSvVrZ8neJd4mzh76ddeHSPyvAd0xMOj01zZxJzx3ODarg/ZCPhpYwcxYfWW5vMlFTe
	gchiMX5fFOxbfPGf5Bc353SeWtPAGbvEkRsafoyPsaCtBIzqgf+A5KEhZib272NKXDC7i/9Am+x
	fDlgloZP9SfsxH8hKo8KbTSQMu30sYfw0NPhIJJF80zOYLxKdwVvn6kZzlL/KAg==
X-Received: by 2002:a17:90b:4b02:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b5e0600d8fmr4435842a91.17.1796491061613;
        Sat, 05 Dec 2026 09:17:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm15381867a91.3.2026.12.05.09.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/damon/ops-common: implement
 DAMON_FILTER_TYPE_ACTIVE operation
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087812.104716.470941636811035781.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-3-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-3-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: E3582160008
X-Rspamd-Server: rspam03
X-Stat-Signature: 3yk58u7o87f8z1pzoc78rsd5iazr7ndt
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796491062-936040
X-HE-Meta: U2FsdGVkX18wtUEmZmBxHI1OKOLVj6HODtCACQOSTmnR2FWOKJczLsCsN/WPKKaY3IHu+D5gPUydBYIadXpH4/1vgXd1HI2XeLADQEtFxBAQrMdBP5WXYFem+Bkb15e8LjLCZaUNizDJkI3haw7cZRvxeI+vso8VVLKwn6MZz1X/xKsRyPfvGY2T2OlP+wQwAGJTSF8WsbU83bOXJSk14NbMU+D346NUXizEqVdt2i6/BW86SrxCCoNmWZPF0q4nO8/6gM1m2qwCEs7p0QriJroDZFBTXzgUaGBnC5kqyb+lifPIPb6DgdoEohlFvMKL6sKghv3xRDKAQnVwl/x3w/V1OFiLhXLO3ejXkblvXpqH93zob4HOdNesXM3eEfrQWlBfymxjhS8c8SiN6OHfulog98VGQpVlJHPgtLRuRy7OVtMMywg45PM0YUfs6EWa/lgGIlt5sq3lhElxIRPpE+FCNCquNY0FdGlEukOYqVtjd3h2Q18oRQAbC6j+yk48GYub0zefu3I21wur9pmdwBtSNqxYd6nGqjUT89d2Q0B/k86eLWetvqTP4+Y07YW3A6R55zSlwDrU6/QalJN8ZDprfLchlz0mLnHb6cTzKiunkdPDlsGmjYqnwZ8kv3UyDuYk3C9eh4a/VL3QWsyZqwqzteW91BiohH2RtTBZSJboYwHgYBa77/cPxN0sp9sOlLTEKTxPJdP613J6YB9KSfAPGKOM5FuKrXIJ8ktToOMhbeJlwwqRMpH4c1IJ+nRwnxFuBhoYpU0JshW2kYdC9lmt1EXlIW1jK/tHDTq/LgbH3gb7Jj5dln7/ZFhreRtOZu5uNoEjsPBInuUePmLtNHGiZZXoL7hjtIbYM/bPCHQDynk5aWIj3EVQMaRg8kWbX8srAWXmPnrDhjxM4Rrt0RzoPvwf58zAqeMj9ChilnKA9wf1ESi/lztBt/KdngYBh2et03u5Ohqq4r0BfP6
 5OAA6GlF
 b5wHVvOqz1uTBIRWpG0QSxS8CecAq4s7iUdiXxP9Z3B7wjrUsQwSXcR2ToNM6Kzuhin9FvCYS02mDzLkuRolTKawvVFQDyixURkjD66gExIm3V2Xe7YI2qdl/x2xp1qPvsETcmyNwLRs0ahLdvfgvMRo2OiZZ4CDHJ317N4XREZqSF+6V4nhz81qGVKq3wcL1aUOyYSZ197JFXecE4dyNqp22sMoV9FOtHSZFTOMJWMzaWbtQELwDm/HyzVrHzRYvXoJYY/tAhs70jrmFSIG09XsTdTIXdcBSJdE87Kgpyn2R6L71VHhlxn9j9qRA4e7vWYibpYm8qxzXXz64nCSr9lCG3ZUqroWdqPtYon3sIZntaAcZdCh15tyXsUY6EXx+CfseJPmdG1aE0Hqxd1jraBB3VHyAQtpk/aRf3MLEU1FYF5gyL94GNqJoAypI9sKjPkYJ6bEjceRDsCaGkHnMFcS/JFbNQRwgnzy6RJU7J4sUQ8hTJLIVziLndJ40iU54BHDj9gxvmNCb6rlJgMRiKB+49yPYB6mHnfLb9PDc3943JO1o7L/oTOl8nm/J/voBKqTF1GlP411VQaub5DUi7B+5zpt8OYGdUFjHz9MGc7h1miWM0tDVnDvj91T8gFnEXVd7NXHYsUqfGPcPSp2eq/nDp3vRQNWH3B3dvm5vfbb9nmfyMviLWFj3Yb5jMaPjYgCvygmfvOvXa1MOVw5IjCFia3nMO0ImvVUN6uunN8BI8vw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Thu, 12 Nov 2026 21:17:08 -0800 SJ Park wrote:

> Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
> to show if the folio of the given memory is on an active LRU list.

Looks like this doesn't work with MGLRU, though. lru_gen_add_folio()
clears PG_active when it puts a folio on a generation list, so
folio_test_active() ends up false for pretty much every folio on the
LRU.

In a QEMU guest on mm-new with MGLRU on, the active probe never hit
while meminfo showed about 130 MiB of Active(anon). With lru_gen/enabled
set to 0, the probe saw roughly that amount. The existing DAMOS active
filter has the same issue.

Since some distros like Arch enable MGLRU by default, it might be worth
handling. Would checking lru_gen_is_active() for the folio's generation
make sense to you? Or maybe just a note in the doc, if that's simpler.

Thanks,
Aveline Noir

