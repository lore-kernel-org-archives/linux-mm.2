Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA5C0606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0raO52QC
Received: by kanga.kvack.org (Postfix)
	id A8B676B061B; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A62FD6B061F; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 951CD6B063F; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 685F26B061B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ACAED1C4708
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:20 +0000 (UTC)
X-FDA: 85496009760.02.D4B0EFE
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	by imf30.hostedemail.com (Postfix) with ESMTP id DD8418000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:18 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0raO52QC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143999;
	b=LSsUm9c9lFt8gqySh8oA6Z8PqWfrHCM+EAkWPeGOifq5ZV0wMzDrsJI2ME8lvHb984QEjH
	O8EV+YKXXHjdtRnANU1/R8db774tC3aXMVcPQf6BOAwbDAGsM1UPs5UDZa23YCdHgQAtEo
	pkRWr4FYEmeJ30uYTwhEULZtquBKy6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j7Itkwaw89DZlXoeHKs4M+vmJLDO805tINgA3J5/7ME=;
	b=gStxR1zY5JKQmIxMD9AGpbNeroRcoaOq3XH7atSOAKqwWs1nyG9rIB2BPdkgSuohKb+Qtg
	s4HemCeXt6Cf8goCsWYZhnNKwdnJu4Oemi405breQil6+P/REqcGG0Q7bhaMLAQHQnMReT
	lKnkKMASHShVIZ4mUEfNZRU/xFELDSQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0raO52QC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so4190566a91.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143998; x=1796748798; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7Itkwaw89DZlXoeHKs4M+vmJLDO805tINgA3J5/7ME=;
        b=0raO52QCMcnjUHyAtap9oUQGfh6JMkXI13qljp1tt2HG2roTXUot56JcQw/o6iPy64
         H1WNvo8H4w91xpzMn6O04pNPjAE5QPqre+Me721STJKiSPN4Cd9E0dMY70Djj+wyWtHI
         XbAnWG0+OByCCO5E2XPeDiz1YeRGhMy0QJQzdZX4PUOJGiB8At/QippSUXweMthWU7/a
         2wTKjeUYJtiL972nDzyOPb1R/iERiHcEZWsdsTQ8e4BjQwbvf5Rv/t8mN51TRWUQWCX0
         DDGcdeah+kHlzo2CPqZeSTDVjuv8bNOjrpP2bMOMizK+0LghiEclZzDd2KUO87GOdGCY
         xKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143998; x=1796748798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7Itkwaw89DZlXoeHKs4M+vmJLDO805tINgA3J5/7ME=;
        b=kmOTAUqDBcshAy9qTTnHwvjaZ+dzvsF9U/Jf/FUBrtkZ5MWrfyEhfMEaSN1O5pNJ6d
         m8+BDg4jwfoSl3Jj8sSZ0P1kAxGpBymq/ATfO+T04wDUSzeyFzewfRTJZeStmA3ztslI
         sPrjvnxBmuDpw1bW4eah4HsGuDZHn47f1n1vBVdr9ELLpwGM84nnAPJim2bbWYPGe1/9
         GNao7ore1IKvlfstw7Wbnvwws3V1gn5OqGrJxBU31QLnqXUFvxItkyv+9ifR0C9YCpra
         Uqwy+DiRWOmydp3sFqQ+7HRdVVeFWxIC2sJ1wxwelSAicW136VFQlmSbcLkV5fiqNWx3
         3iKQ==
X-Forwarded-Encrypted: i=1; AL+hErH1cAnVyNFz1ULIOkn3DeeQahwp9fAl6B6JCe32qmRdtsRId0rA0zbdHm3V6+UovRwClidhQKZwdA==@kvack.org
X-Gm-Message-State: APuU4Z8rmdTQVKeM0Q4JVTbUUX0uVg1VZxoowPWGICN40yxDF1i6DHdM
	bSDusCZa70nwhSmmNFJBfQMD5LJoWBS3SZPLdRvkndEPJ675xzgBp6R5
X-Gm-Gg: AZFdTZeSmsqNLXZNFsbwaacE42ldWmM5byVYDHsSNKmoeVvnCOa/ltUdTnuGe2Mi02h
	9aK6jbAqnk4c8vUm8MmT4e/uP2r9Srw+32b4vJb1jFuVqRgPfSLb50qhGL/aMJi6+X5cpoTf8wi
	j+zvmBk0vYLK1P+wzsfTqVDGDaFoyzYof3OITC58qZIIJdpOOoJtWXl/UfebMnAC/T2GIIEpcf7
	wthh13giYbQhCkxSWlN1r1N6S8J2n+CIy+cs44CHp8x5iNKLXgpNRvv6Z9Gjv96CkQCJhQYs/oz
	xG5Pgi+xVpR26AOTGOUWHlygUXsyxop+1OBUcBB01Eis2RX5gAD0EVr6VlENYLWDssuD7+VHCdL
	BtISXo5y4TuTzKDfaYvN2dDj6IP8IMMl1UBxExdKgzOhttbKenN0hlMoVC0FlSef8JJ5NGs9i77
	hY+Fj3TXJzOVQX+ywxShasO/XG5XxD9/3iMi3fISxutVaWZBCH+MGk14gCYpz3Wy/GHz9h85fww
	7AzJa7LjgLZSkdQd7MDUHApY5camNLupMv2QFh1HozQK0XroxWuZ64vR9L7LRCxeU1ltfitBjw1
	WQLeqB7CP1T916C19gadnQ2SoUMuBUhfz/JTvwtSYp9PQlOx8rbS
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr37243110a91.2.1796143997429;
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 2/3] mm/slub: use kmem_cache_alloc() in bootstrap()
Date: Wed,  2 Dec 2026 01:52:50 +0900
Message-ID: <20261201165256.1286791-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kzzf6uemcbb3gqsw461mdwn74ux9d4dj
X-Rspamd-Queue-Id: DD8418000D
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796143998-182997
X-HE-Meta: U2FsdGVkX18Xa24bq5DDejETWENSg2iUvRNhsGCR9GZKyknx4Yz2aePm+boi8swc26gnWkQ4YCkYxXgh4gTOnv2QzzDd8V0nGO5bQeoZGcCq27m1vnfAIRbZ8713x3+5Y8YrOwkB7EPTFpOSNSaO9yMvllrFZo13xdJ/QoBGhXSZshB4cBNrUIhscq07+3yig+ay+cuKsNcDwrjZN3RflRAINXw/znTIZgmdptLvQHJIR8n26ypHvC4qx2BTvhtPa1gTYFbhS2ekNdw4Q2hJIVFu23H7jwZC9kVuK4TZhNlnAXd7SV96AE9t3Y9q7WdMDGveR0nthb5uMgEpNJVhq29VcWhTLsUNq7bYS98bJiJDiVWSTmSUVEPzOUAVtuGL/IcYmZ89n8M4q76/t6/L3C2CrLmqKulfAIWfa0BoI5gaJZL7ibJk2NtaTxJJia0Wi+7N52Og49PkMNsF5pS+cH2bCYtXxdCrzDdTMP3MPHoUK42hJrZPa5kds1v7vo0D/gWpD0aoBHW6u90nAzAOAZs29eI1+7J2jal6u6+woET77UCLVeyma4f/wYGoWC6iwAqsQVlDSyB0p0Iy9eXuE8W53tFjs3WYjD1ASNNZgcopp4/qk3AaX/6yQApP35e4MshrwJC7nlXlUReiMNJ5PiMCFNXiOTBPgQ0kQtC+cETnU/WaRTMnnwJOd6tZjE5SsbLVDbEsYaAG4w2DilCKNFcwDBqD1GRrYcK2DkwZ++cthENY/YuwIepEZgF6EI6DY8+OEtV5S+jc5TxRqbicigZ4+eRtZJ5ZUf1WwJ0SrZ3TStswl9hEyI5Xc4iF7bNokmbxwRkBjb1zELci6zL8iYY2ZVdyJFSkTrrc73a5tDnCTwwWYgISpcSnoxXmUsoiQ7+h6sKrAOwigilv865kRvaicjTYMpBqy7zRCZ5EU0eX4HZKxoXizR7TAl74TSYK9o6B5u6J7yG+prtQTjP
 e0R2duf2
 mu8FIFtZ2Qsu0UnD1ixYZ3FQkfURILa/NtoHAvi8/KfLTAKruyixZEUXTVrPqqvI63iIEWkJiHUom4Cx7W7ZF1hCDRiw1KbZlmY+rDfOgRxjq/4n19zqxdP7BvSiXAhgjf5guVhZdqCYcpD2zDvZC+7wVWhqYVmPWypQ0Po8rKC8bGJg5zglub4ArLWeZJlpXFYCChqiN4FvR9ro8jGuwTdDwqrESj2I4fXRxdSb3rDlNiXYlvM8dYHOKLf+FvpYFuvGg6U6qr62SiyUqXME6voI+TntxJnD6Fg9zEyAlPClTYaV96VWVDy6FOa8hh0PVgKzO3klnup7h2u/PPm6RRWqoOGWhScYM8fG/01fSkz+KTgSHSeR6JM+dHOvZjORs5wVoY+C8CZ10UPqN3roe9VJ8GzX4++V8ylNwr3nsrAk90+pnC8k2t8865J9OPIpNUePukh++86l4Mfdu9mtpwvvs2t9iG14vxEs/L7Ig0G5/KjOf6S5hC8vtTe9RIe45imki2Qbx+hw3tz67MF4WQvYSQYo2tBz4uQ8pV5mF3PG3Mu4UWcBSgA8OZfZlX9OaCNmu8O6fFq/fkstX1HzQPyKoyhBYJ4XXDrQ3USv/MNhtKLFbe9z+EDPkQ9BcUfstvnNNUn17glUF3UTpMMg0MS/KUgiW32E5yJIeUovsqkqZcPI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bootstrap() allocates a kmem_cache with kmem_cache_zalloc(), which
returns zero-initialized memory. memcpy() then overwrites the whole
object, and nothing uses it in between.

So allocate it with kmem_cache_alloc() instead.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index e966a0de1515..8e6e900fc39b 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8671,7 +8671,7 @@ static int slab_memory_callback(struct notifier_block *self,
 static struct kmem_cache * __init bootstrap(struct kmem_cache *static_cache)
 {
 	int node;
-	struct kmem_cache *s = kmem_cache_zalloc(kmem_cache, GFP_NOWAIT);
+	struct kmem_cache *s = kmem_cache_alloc(kmem_cache, GFP_NOWAIT);
 	struct kmem_cache_node *n;
 
 	memcpy(s, static_cache, kmem_cache->object_size);
-- 
2.53.0


