Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F0E9606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 10:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYwttZKl
Received: by kanga.kvack.org (Postfix)
	id 42A8D6B05B3; Sat,  5 Dec 2026 05:56:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38C8E6B05B4; Sat,  5 Dec 2026 05:56:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A2256B05B5; Sat,  5 Dec 2026 05:56:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 00AC86B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:56:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E2293140320
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:56:05 +0000 (UTC)
X-FDA: 85509624690.06.876666D
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0DAB2A000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:56:03 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tYwttZKl;
	spf=pass (imf25.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796468164;
	b=uQ2a+FT1FqHTtdfgNt7e5c0VSeqpHsKEEy46L7svnYQhFbkc9vsiUUW/VMUqhJf9TnVFw9
	ap8WMs+z4LknMBHuzgF+gOuEJLSQkltuwohYE1ytc5fm+2zHcfhcS4ZSBmF5A2aVr6w24q
	ntYrwCfTPPpns17aK/JO8cO3tk5qizA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796468164;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
	b=xXmoCnMfJz8SNjnDtUMaCjxAECfFdxMHPzN+thG8qja/lskvMD+p36S5sIVc9KgNXrlk0s
	tQU7vPvyVVfaUdpIQO3mo0VL088FQT0zpEynsMyVncNq2klxvyyoNEaugkhIP+6D72AnP9
	+GcPkb66HB0cFkWeysidXxVrBjmjxBY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tYwttZKl;
	spf=pass (imf25.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso2239093eec.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 02:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468163; x=1797072963; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=tYwttZKl4qGuQKFMzMjsGiUaQuBNydFCgbxFmbyjYmYoUK0iR8kd6aNU+d9z66N3GR
         H89jm7GcB1dz4gZkpylkWCGr68SaemcW7RK+oAY6n5M/Wnczs/y0Z0QCSj9A97ht0Chu
         xSJE1ZSYl3lEYSarQ6eu5aH76zQ+NKZAYrHdude8eA/KexrKxzFnNkhyFtE2vQ/iWMrR
         1Cq+w+c2sK3d3fyOX/SPjE20eO/tk2gfxpBQq0k37ZK8fHm5N+w8A0XTp7kpKsn/e8kE
         ZpOhCuQ7EH8IH2/dvf0ocRDBwzi7LaAx5hfGyv+meqIbxT1BF0mgVsQDrTIOyYVKbeuB
         SItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468163; x=1797072963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=XozFa7ZFkGBmyU7RTrWIEnxdIkxG+OG2h0a0+CDZu0glylTYGyMMoYLs7xQyNHyAdW
         ZHhJaWb56fIAuvAA7TXXu19zi54pY2sqKGoiF3ChZDTYuSLkKkokbokxe0W80fRyjCKc
         MKh01dwjKz6UjGFQ1MvtLVzh/YdqeazAqXEi05c7u7FbdKvBtZiVezYCfUgA2YKXx6fK
         yGhEfDJFJarkzN0SDZRjSVSpkk3NCdXKufYvoMmuZNO2PGwGk+d1i6jZWRGG3wTrvc9w
         KHLy2mX/4GV94+qbOPLcgGYqg5QNACCVMBnqChnHWjyzJc46U6Rr0k5jXrZYOpAgWwLt
         Qm1A==
X-Forwarded-Encrypted: i=1; AL+hErGcu4mJW/BewMflMW5cEWivT2g3LdDrehiszFBrs1hp8lVQvFSENsQ2dqOtpXC5AsyTltkZ9Y9jFQ==@kvack.org
X-Gm-Message-State: AB4q+uF/+ccYTbe9hXQ6JvAsZH59XZZS1pne4/NP3b/0cUqtP5LudUsg
	Yz9Rak3rUmB9m9luWX0ww9O89qLMEFM17sq3sZWaIhtTHDCjMvbWlVn8VoVkajs8lgfSqA==
X-Gm-Gg: AZFdTZcTJxovRZAZiS8wSPayBxoDJY7ns+3GO+JvkFzxs+JuHq+yKnsjj92SONfNzjT
	GOPp2kjKAHHscQz0jSgLtFfa8L/5nRoDUxyryKFdNqLMdyBt7dIipfluwNACZmKNmHF5Ikh70P2
	Cgcai+TcBMXzeQC+dXdDWPoUHuWns3oc9MXvYU/cvPlykSyJlLyqpd1LvgScAOwsHa8NKSkDKf2
	Tb0I6z/vgIMWB5GghGFnB1pLKykX22xBSnuq0P06fYWp+QnDyuydWWXJiJIxfzMGR1BOgvm4N4x
	NojIli1GbftdAI38ug59jvZDQ8pOuyOf4lg4R17k4nyCCI8XQ/8G1syzb2keeXkrzoMw5XrRbus
	7G47SE+okbFtTkd8wX7hzHOopF7eyuzBl4FGo4UepWddDbKWt8dUo1lrdU/ApbUKBPUBrIuOObk
	b13awNZhF9vEVSTSYtBFJShjPKXQouqErxKP8C1XKwgTlDozWTmbyKgHi9v9RHkdO04/mduWpfX
	bPLwkaNBHp+CtLAm2ZMEWrCdp3CXZpe/B2PddszF2AB52VlxqZEpdloGwhRxvt5uLrO5e9mgtDz
	CKCQkRFKDvBQLCCps4UCk8TzrKpfM+4OtvjBQgprdY7HsKVrGGX0rLmYOOS0HKOzOcgJ
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr4900564eec.21.1796468162668;
        Sat, 05 Dec 2026 02:56:02 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:01 -0800 (PST)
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
Subject: [PATCH 1/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:46 +0000
Message-ID: <20261205105547.1251214-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0DAB2A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: 9zfji4txz3y1iwh5w4t5cu7xtmf9zy31
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796468163-320575
X-HE-Meta: U2FsdGVkX190HfvC6ijedsSvoZUDO+tD4vTN9j6PoHBurNq4kNI3jfl7i0TmJUUo+qU64pwVseNJ9uZBPXDMae5dJa6YwDvpbjuvsE9qZFhnNIYXSBXUzaqD+uoh+v5kiNMMsjNHbgDfqh2FmtYmlK1VpHjpaU/bTQG5zdCQDzJt9tgRZ0OlQgjlJtawiwRQgbPk9l5jb7nR+DsrcjwEYIoC0uZj5SPLHKPPeABUoMk7M7kLaX7sCAVPOzCNLCuijqjYdHOFxMcm1o2mqwFpgPMkathKvNgdoBXjwRf6OUYWSQySU0fRGGW41Z5iAoYtJPF603HGCIn9DnD0pHZpoWXH9IXm7fdmNbSTvzARxsaDI2zg7EzsAk76H8yVYA2FN4BAdBM/fSvoWXMGmVtfpgFyuuYekwpzDw6ogPjOJ2aMZ3qrJpeBqaHVvKbms+9HPvr0ISWFGrIdZg1xLMRt62lfwkIqV7c1IJKS4z5BWU2FAnsMQpt0N49KVcPwSAfBVFcohISngnZc7wvsYHtPZ6joRqBSpecCCOCbJObM+bvQ6HE0tHz4Q3bpbPsCSDLY9+ROxGDsKQKtdQTgLFjJAg3tDgmgmdk//h1euvj3jvem/G7rwC2tB6oJPPm18Hp4rZmq7OcdB3F3rAQJd8QudklXcOk1G4VgfJ7kolzw/vXJ2/H4sfRTwOtuWR05FiJSuMwSwDKo7Q3rHlKpEV/lD+OyTNaU+EdyDjdcgkmF5cFBlfmG7FvqkxNDq60X/4ybZRI4DlosVmzSd7n3p6RsHXtweBSZj0DOSc7G2Nrz1BOWBGGb5pDBJb+JWMdi9fE9hS5dnE1HqqwYEdizPrD/x/kJDXTZrxwngKS3bownZmBNMiWfL1lE0VQVBpyPcYXUfIthzVvcse3qw5xlJfVdRAVz6vGjwodnv1C7THIe5Y1tVCK5JRED3khIJPzuUPIpptlqKUGxfBDxjMvVXCA
 7wQ9o6L8
 Eh4Ndol1Bw+18HB9tg/XY0Fk5BmgZlgcXGrzla3/qx2nFFDEeckaSmAaNIs/VjLCs43Fnn2wVrvTLqXLlGDAWd5DBfMfIWCVikvGmyy4xYSNCx8y/WRoSfifhkFJx+oXT4tqpMfql+rArYkqmo/CenNxTK/bP/gYbG3HBTYZrNNqc2L3vYWGuySvijjCEAxOOti+H06k5AU0HQpJL+Dn+erVINOkSnJ+/PEeUgvtou5Cnx7mCNuI8LRXaSP1lqtJB/0GIbKk8QKfoNbel1dZwcaqRSDdd7O0x6IMeqyCDvweozwJ2xCnC1VottkLjRk2y0CzLEqW3D1adHZFFNwBhVC/AZ6E+aKRBYhXUYIefK9ynuVNwR+Ip1Cd9H7WLU6oyH51JDTjYkQKjuwAY3NlfY9Mh7V4XYuyslKTOkqJrYpcP9okIxlDB3xabQF50c6PkVNu9P7ewEDgP7Fun1j2CuX8xd58zpZloF6pCUoMyuvRnDmUDMpgJqBkJjWsONNn7i5MtTSrSdiS4ypHVyLCKIdzXOXKvgIdvDBsf7DKrh6dTCagxxUzHwYxL7zvc+IaXbE2JnQ8PzyYnahimuluJfRkKxKPbi/YZ9N3sSqvtsGyGqI5LuH9s4SbXgitR1LbRtY/wsEX+/xfDffDHkmTSvCYpvbQhtxQD30av60xjcMeHuftv1ieFsKpDloMoi38c6iXiaGhZzLg3TuYphbYZE6qsm6NJKy/61rTWsaO49RI8oeHVSj7dZxZMy+bA+N64RdPn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With MDWE (PR_MDWE_REFUSE_EXEC_GAIN), mmap() and mprotect() refuse to
make memory writable and executable, and MDWE is inherited across
execve() by default. But a program whose PT_GNU_STACK has PF_X still
gets a writable and executable stack: setup_arg_pages() adds VM_EXEC
with mprotect_fixup(), which doesn't check map_deny_write_exec().

Under MDWE, clear VM_EXEC for EXSTACK_ENABLE_X as for EXSTACK_DISABLE_X,
and warn once. Don't fail the exec: the marking can be an accident, as
in the first example of commit 47a2ebb7f505 ("execve: warn if process
starts with executable stack"). A marked program that runs code from
its stack gets SIGSEGV instead.

Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Cc: <stable+noautosel@kernel.org> # code run from the stack gets SIGSEGV under MDWE
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 fs/exec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d23f87301abf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -660,12 +660,21 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	/*
 	 * Adjust stack execute permissions; explicitly enable for
 	 * EXSTACK_ENABLE_X, disable for EXSTACK_DISABLE_X and leave alone
-	 * (arch default) otherwise.
+	 * (arch default) otherwise. MDWE refuses writable and executable
+	 * memory, so under MDWE treat EXSTACK_ENABLE_X as EXSTACK_DISABLE_X.
+	 * The marking can be an accident, so don't fail the exec.
 	 */
-	if (unlikely(executable_stack == EXSTACK_ENABLE_X))
-		vm_flags |= VM_EXEC;
-	else if (executable_stack == EXSTACK_DISABLE_X)
+	if (unlikely(executable_stack == EXSTACK_ENABLE_X)) {
+		if (mm_flags_test(MMF_HAS_MDWE, mm)) {
+			pr_warn_once("process '%pD4' asked for an executable stack, not granted under MDWE\n",
+				     bprm->file);
+			vm_flags &= ~VM_EXEC;
+		} else {
+			vm_flags |= VM_EXEC;
+		}
+	} else if (executable_stack == EXSTACK_DISABLE_X) {
 		vm_flags &= ~VM_EXEC;
+	}
 	vm_flags |= mm->def_flags;
 	vm_flags |= VM_STACK_INCOMPLETE_SETUP;
 
-- 
2.53.0


