Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B60EF606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYyg/Z66
Received: by kanga.kvack.org (Postfix)
	id B85F36B05B2; Sat, 28 Nov 2026 23:00:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0EB86B05B3; Sat, 28 Nov 2026 23:00:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D6836B05B4; Sat, 28 Nov 2026 23:00:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 552126B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:31 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B2803C0806
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:30 +0000 (UTC)
X-FDA: 85486804620.26.E173DA2
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf17.hostedemail.com (Postfix) with ESMTP id E889B40005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="oYyg/Z66";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924829;
	b=nV6hz5U9DWPX+S9TkeH0is90+De2ibcneCuPmMUH8nZzs4dGBbkp1T/z401ng8BYA8X0Db
	YsvU1BxVbu57YXsYhzqdm4LNqDSmUhSTS7PYW8mAkeuvFjpip7F6OhEM/WUK/VMvYcinS9
	GVxsLOX+jjqu96ag0xQXhG4ApCwFt/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
	b=SeX6OnVI+mZYRGSdEepmX3o20nKpmvUN7aNsYijCplGSdAIhk12zC5OU/Ymf8ftkajOi0F
	l82yBpHTGeiokLY+bPMv1Zxj58CPPH11T4jP8cj4G5UhudRLXhExX9s3fZ2nWEY/OJsqLd
	IR2xcnmGidKKt0yelIVpNJAZrc343+U=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="oYyg/Z66";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f20c3aaa5so780498985a.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924828; x=1796529628; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=oYyg/Z66Po1V39QN5A6eFThmfkY3Nz57WsxX4cBj7ADgz++mWO+zcyjsDqyTF8iB3g
         ulk5XnlPK7qqklc5I0FAEGEtsCRI3iVQdYk9k5GftTG1+kBLeS36yfuYqqxevWz4Jslu
         H8rVIoq5yj2aJ0I6ZDVdvU3QrqxVdNnpOW+sDpQR7YscQaBJV4ko09IMcCywxo+i9xwO
         xj9UwqI2AgkMdPcI0t7VugNuFQk2F7XdgxpiXlxfAySKFf9ZB2JpVaCs1OBfr6/1iwWK
         gl23oTa96Kwaac6IUTj3HfaqkKv0tiSwLTBaV00J7VLz2xX9n7i+wAcySUNg1X8txf4v
         rGzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924828; x=1796529628;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=VVCUkCeR+5ju8pH7IpI/gRGypEJwL49mDxNB20u2N0hGUYZuEJJ0UqOqzxK4KQa0dv
         h9d0W5IejnZ/RM4kE/x7SwExaxDQiWzJZIn6CNz5FYdhY5N4RVf5gDJJY2jrxI2dBWTz
         1pzY4ad/GvTBqb9kYFnyMjExt1V/UYZzENz4Zj7VlaO1IkKFXiBX1anKXNekm0wXHKKm
         6uqDH3LZnoE+EJ/O9pMvGq1jfcSZ3cuZc6spzPzz9Iakn7od91+vdJ0nxZIU+g+FTSVL
         7PCttnMUVjn9XgoWC+L4dPrJ0mvuabklBVrdCRxdO5rToGd9QJsSjzBw17OXe6RQXmHw
         eTgA==
X-Forwarded-Encrypted: i=1; AL+hErFvekp/TwNMzPqW5L1YIO0l8CIGfsyu+K/Pfq7MvJw5B/MpWeCh0dsF0xd8Xgjx/eZA7n9cJmRZWA==@kvack.org
X-Gm-Message-State: APuU4Z9/DpvhZfdjq2QAyNI3WSaj2Dk6qmRU/ZyoaKmE3a/CkCfuCkB6
	zD7ra+KAc54jPHZsOf7v1Pd5efFbcj3nXUOBPgN+96I9gyZTFLR9h0G8
X-Gm-Gg: AZFdTZeYjAolI2j/IcEVg34i9cANFlI02bURXpEjSYhnQgmrqOzhwLPFWQ/hxSL4OgY
	gy7F8ljl22RqgGfomW8+kT/i9p3ShL9AaU9c8SVZbkH8JBFoMn2Bw7s+6p6M9Vtz2LBZjwlVUli
	o3GUgRNEtiYq+vSdifiVOHS32mJ6LbCkwZgTVmMvUUEXzbfSbq9n7c9M7pna/HMIXRPW6h2ogTz
	SfWRaNVGbjxT9TTwTpxskoZkxgf/iLxiwk0vacnNIRQ7u7fFOTvCaK5a4NgaXZvp/mBZJOAERHL
	PwnNDgPSzpgrrhLX36bi9+ZaTnLv2ZIjGMwfPAmXuFTQhF42xpdx8Jvx0QCxkF7tlqyCo/Jm000
	rJW/MeSgxwHRxA7YtMo47KVouFYeME7F83cqKDygBQBn3a7BzCXuxgVUTma1aQdqsC2p5j2+B+7
	TgcCnpoTIRNwqbGp+982e1zMrxi9jelKnXxeyF1itQeHC8z8pyOkznYls1ejh4eTOHSxEUuJEBF
	REBXU/t4p7tgmFxwaeJaAJqGPkn05/LwdLlHjWJIAPJWHbGIHWVW/ZYBloyMMS9cAdD2/+y1Rsm
	xnqNN/PY3sR2OQH0nMKvJ3CyzQwHogmuy787UrM0DV7VtbVhqC0q6TMfG0aAbG3E4eiPNchUYSd
	WtpyKIBvBrI9In6cx7EtHtvB4cQ==
X-Received: by 2002:a05:620a:2550:b0:949:70ec:7e98 with SMTP id af79cd13be357-949baa13290mr5530703785a.40.1795924827876;
        Sat, 28 Nov 2026 20:00:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm2190843985a.3.2026.11.28.20.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:27 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
Date: Sun, 29 Nov 2026 07:00:22 +0300
Message-ID: <20261129040025.37113-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rftf6pro145twj4r9smucheaskbr1exb
X-Rspamd-Queue-Id: E889B40005
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795924828-854000
X-HE-Meta: U2FsdGVkX19BPpqm572WANafZfwgQr1Bkw7UJ3Rl+RIEs7MymhjLsCUwcjYbCrBCErCwGviFQrwBYKqktVXxsjKj6nJa2yvKvdZmWcLowi7XYzxFp500ytnsmqv7J9OpVogkLQb4n4i5IE8xAGK81TrdFpIBPEaXOVnlUJc9A57ubGVnpNP5VWwMmo89OyCvP+h4F7leywX4YpygiqF5XGdkKpbcSsmC4v3Vav3mORahvS7Av0aYwzsTzOAdLiEaGlaajV2eg9DkwUnrcV11w0yAiktcqZ6Ju1rnf9NlxfQ2v83Kx0vwCYLYLX0FBHosWe9zNviMLag1WAQxdDyz5C2oPKSLkItcs0xSfWM8FroIE++uVz4LlOmB2PrdNqa7k4MhWmj8NN1iQulWHkpHcLfIMfzHLhPxpXAs7QXG9U3UfX5UQvi8xW//hsdqKHak/aG9vAXxbo1Vq98NTKcgZoSahlNstQHJtG4+jjB+L7IwOqCCLPIidE8S2tS7BcmxPiCHaRSVrf0eAjdGleO8wHl7B01UHMv+X/+DAgDUF3/B42+UPz54wIzZFvBBWBzRS+OQTPb/wVQ0UI9ImR6cEYthuXXCKMMEVBfYy4XyR0lSovoi4OMUBKuaDZTYrNOwKSbGMy8QSxrP47XiwKxDJ0YYcnTC1DI7bZrvhCq9oa0VDh9agNoUe5ph3BjrlGIj76pQ3law67/1kOJhuEcE+zps1sV2OvwTLh9Q4GT+dN7tOuYXk0B2iEcHV6DSM3oon9jABYKQ/ufN2BYhtpzYxnDefwZh5f/nGi4QFuAlMA6oSF3fH/YqrbVS3cBXsF92rELwAjyT0zWU2SjcBB/nqR7Ej/DifvRdLroKxQt3x7dq5vCBGGEGRCGBuNtj1NSezv1pUp2zA7ASacIZmI4GR9/MmWRRnNAxm4sS15wi4pQyRvyNRSnCgxDdJluASQHHyHln1bKutoFCHzDuMnc
 BQsreKd3
 ZL7wmd8CLO4iwnyarlX6mNwcbX2Jm+rRXLCBFV4TQdM4uP43uVORV2ITI0ORXMNRosQgOV2hcQRxVNhjaZgFvPtEnJ3lT5PBydaCv9Ii+/gEnTVLKxgGUPOGnZ4CEjUZbOVMaJoKcgMHoVlk/moFJ/Om87N7mMlzif+xk5bzxInbEY76cign/N6yPZN5yOgnYSVxAJoCIwBGpgej965NqJhFwpO7pXA6D2tR0oVux3ZIBgnYPI360N91Pmz5dmVyMBJ6e75/WVRI1CKBRDagU1TE2kYgBSPGGUC2lGjkoapsnzgTpZtUL/nqUYRnaYKG4P7XA3Njk3/NLVQG4gvn2GTEtCqhNEJUMw5VW9kRbCdY+9o0PQY5bpzyBh2Upuqk+OuDaeYxcI1IhSEtCq76Ug5Zy2/tTDLbNJJ+7kTk9lF8uM3nweD5RFtmuon92MYwXNajOPbTWkg6NN5nTN4pLhKlop9gal9IMWsJaawIQ/zEyWNLnpnrAr8G0Lz/Dm9Hbf/oo26imD13GLevF+oD6W335AKebYjiBa0lRclLqFu2NDeB2Ng9NWG9T4EhtrchyAAQ1Ngt7w1Jo8ys22zkBtDqH8rKQrK6JXMJmoVBISFnEnoEEIx/6HqNc4LNDxr4E+AFGzpJKlxq8+wwrJE/hk7+JZwpSgktKA8Vwm+MmMN+FxQTzeMwLkKc/GdWj80fRqx+jzjP6Ee6X4rM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write through /proc/self/mem into a mapping that is not writable is
performed by the kernel as a forced write.  Since commit
41e8149c8892 ("proc: add config & param to block forcing mem writes")
such a write is refused unless the writing task is tracing the target
task, the kernel was built with CONFIG_PROC_MEM_ALWAYS_FORCE, or it was
booted with proc_mem.force_override=always.  Commit
599bbba5a36f ("proc: make PROC_MEM_FORCE_PTRACE the Kconfig default") made
the refusal the default.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config.
That fragment is merged into the kernel configuration only when it is
requested, so a test binary run against a distribution kernel is not
covered, and mkdirty and the ksm PROT_NONE test then report failures
instead of skipping:

    not ok 1 write() failed
    not ok 5 ptrace write failed

The first patch adds a probe to vm_util that reports whether such a write
is permitted.  The kernel reports a refused forced write as -EIO, because
the transfer copies zero bytes and mem_rw() maps that to -EIO.  The same
error also covers any other zero-byte remote access, so the probe treats
-EIO as a refusal but returns a distinct value for every other outcome:
the tests skip only on -EIO, and once the probe is allowed a real fault in
the test below still fails.

This is deliberately not a check of errno on the tests' own write: that
was raised in the April discussion of the mm/config fix, and checking the
result of the operation under test cannot tell a policy refusal from a
failure of the operation itself.  The probe isolates the question, and
the test then either runs unchanged or is skipped at its entry.

Tested on x86_64 with a kernel built from this base whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot
    mkdirty              pass:3 skip:3 (2 EIO from the probe, 1 no uffd)
    ksm_functional_tests pass:8 skip:2 (test_prot_none, 1 no uffd)

  boot with proc_mem.force_override=always
    mkdirty              pass:5 skip:1 (no uffd)
    ksm_functional_tests pass:9 skip:1 (no uffd)

When the probe causes a skip, it is reported as "FOLL_FORCE write into
a ... mapping returned EIO", and no other test changes its result.


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 +++
 tools/testing/selftests/mm/mkdirty.c          | 13 ++++++
 tools/testing/selftests/mm/vm_util.c          | 42 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          | 16 +++++++
 4 files changed, 76 insertions(+)

-- 
2.43.0


