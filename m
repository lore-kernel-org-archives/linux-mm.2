Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18380606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IRmsEaoC
Received: by kanga.kvack.org (Postfix)
	id B2AE06B064D; Wed,  2 Dec 2026 15:43:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B02966B064F; Wed,  2 Dec 2026 15:43:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A19466B0650; Wed,  2 Dec 2026 15:43:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E6EF46B064D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:43:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 533B6C035E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:43:19 +0000 (UTC)
X-FDA: 85500218118.24.1739614
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 431BE18000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IRmsEaoC;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf16.hostedemail.com: domain of ramakrishna.katta@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ramakrishna.katta@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796244197;
	b=HGV91vxkOeYzmTXNWxAMxwDmDVmjV0G6vsgH8UymAyQsoz983iaQ0jkKKNHmqqTbvXaZUT
	9XaNTTmDSeO0uSnUhI2yt6LwQjRtQx6olFrjz7QfEJYQmpk774OazIZhJU1jDXvSJPYRty
	P7Gn8AT+vQqJ6VOpEo9798FUXVHS1Bc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796244197;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=gCkypOjs44gHEC7awyJ9ozhbW++lurziF502qNevrYk=;
	b=cJpQFxqp8MERR0hAoLdtJ6fIC+hw7+2EsP6WOTay1teGafILUZw6poPvI5h4J17OQkiH/b
	zTJwx8CZCeApA5l18/I2XvLFgiB3Q/4TyFa/+j/G/I2E+ocDTsSG/Q91V9mfl15JxBuL/6
	3gpsk5WfHoILsb2HDTPBlD16eNAhO2c=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IRmsEaoC;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf16.hostedemail.com: domain of ramakrishna.katta@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ramakrishna.katta@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5CC101570;
	Wed,  2 Dec 2026 12:43:13 -0800 (PST)
Received: from e132961.arm.com (unknown [10.57.20.171])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 174323F86F;
	Wed,  2 Dec 2026 12:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796244196; bh=DiParvLXSaKdvkD59de0qBwebncOjRD+rxAnNZ6fdu0=;
	h=From:To:Cc:Subject:Date:From;
	b=IRmsEaoC5uDZC1KFZ2KENzbHiSOT4nRIhC8PuBBCGJGdishV5otxcwKKtCa9wu5Fi
	 a5+fj8Lwr4nRIdpDbImsi3uhmw+/d64CExDIsAdYW+ljh6ycerqvNmmIdiK7oZeN8h
	 1WFg7DI+AMnyJn8bagwV5gXliMGKicGvmhhF1wgg=
From: Rama Krishna Katta <ramakrishna.katta@arm.com>
To: david@kernel.org,
	osalvador@suse.de,
	shuah@kernel.org
Cc: linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Annam Sai Manisha <Annam.SaiManisha@arm.com>
Subject: [PATCH v2] selftests/mm: improve memory hotplug test reliability
Date: Wed,  2 Dec 2026 20:43:03 +0000
Message-Id: <20261202204303.2777765-1-ramakrishna.katta@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 431BE18000C
X-Stat-Signature: e5xrrg5fqdu8hgbj8kbtujjo9qbekqej
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796244197-718261
X-HE-Meta: U2FsdGVkX18tThzQJOru7fD+DSXPxptAD2yhgCbw+nW7BNAI8xPrHBY75LUSRDDFGuGcLBS0iW/Sz7V452YPGiFXDsmf5AKqh/5wwmA3EOe10Mj/J/eMK1F3EYNYxgzk3q1Z/wmH6HLQWf/XNkH9NMly4kxW4pwh7jjMpDkfoSEFE2zRf9hKQrS6eqNU3zBL3i0cK+15mAXu2BG9pSKJCqOkTbVhtKUrnmX6JU4OJC/r8WiGHrRFUwM56tyI9mBIlQTffj8tI0a3KM4iFpm5Zv3Q1Ofdg8jBjISDqf20tdJrpdOt5Jub0F25S1bBwAsC8qRpx6O7iVnt3CdtR0AliTBEwSWfzveToQD+rASPc6IDBouVqtTy8gmj7pwug9Gc9XitDLBOOeM7EC6hRKbhx2H/VL3iDXVhScpQzzqW3/gC5zulA56FBOn+jOTac7jLazjXFigCUHtFFPJ1iclj3BvsLGv+ekwxj87qv20RLAC0quuSO5rxXgtn8BnUM6r8SoGYIFCrO/KfLyp/k7sTG05ta+ixveQtOcrr40pdiWbp6Zv7IBYa+JJJjbRcesIEMN/GnwSzwVBDSGp3ZUP8SsZuEbgEAk4HFPDdp/GZzZa2WFBx/yDvLPvoDThhQ4QbzRDnv8yVqu6nyflzyL5Ys1NePhPZZ3H0H3IDUXuNUdqvfm7X46bY1nszc7LhzvYo5QCmR/P4VWfs5v8fnOwGlQUJiq5HJ/vNp5z6C9rhQtOJjlVhaj4IgqIA6JV29oQpFXyqFQvdr5d4cbqBadyLeW8bL+xazMsWuSVkaGsmVC9C1Fgs/KOnMB0aS0VgzBUM9pFzJnMx7IATgCUvcQSO0DAadNLJ7nSvckql4ls03q2p8bWgxxTnrYYnqPMhEdTbgkPiDDEq/47OZT3a8oHSrWSn7wLHzmwWZqHgEbOcq6tAaazmMeFDV7sHz7pRXSyKgS7PHg8hJIT0+MHu3Cq
 /ep8Q4Oc
 qDGinvwJww1c51FfKfnIHPlRAceFH5ul7ZKqDNQIsUEI9eIQhUQUq+mPw784mTk7gMy5XcKidxBA/8ySltEpMRhTWPhOCUpGuxJtTV7lHf3aqxmCDYgSRBtSMkGEPpPFQ6LCTBDGDIDWMPkd+ITdNRX9EoR62etaOWmp9DXkhDXTbd+GuBG4STP7cJRGgfNlXCZVztclIkLxMpeiEJO4Q9lz6Z/vgS4kJcIOEavc6tJ7ptrPA1HRqPTKuQVp5lbz6vWeiCPUAwYK6/pfmNSar5L2aMBnijQNYTltVJKMyu2DQODoKN+RnlK2TVldcKOVisUwGeVEcvBhyji9eoeiAZXwx+LKOgissAHPFRN7DCdmLNiEbDJnqM3aiayCOHolRTmjZkKCcsM55PaRpRD1XYw2NpcfDMVbXgNG1rPB49RJZ2MqwyjNnXbaqs95nrPptzZj1li5uofwJ70BCqskPHTUxHhbZi6CrgDbVYb99J5BTlfoOPMLPSLCxkvdWLLCpGkGrLjKHl7mbYWwGFJsl6ld7kg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The removable sysfs attribute does not guarantee that a memory block
can be offlined. The memory hotplug selftest can therefore select
blocks that contain unmovable allocations and fail during setup.

Convert the test to KTAP and select up to four blocks by preferring
offline blocks and trying to offline up to eight online blocks. Limit
each offlining attempt to ten seconds, with a two-second grace period,
and skip if discovery cannot select a block. Give the kselftest runner
360 seconds for discovery, testing and cleanup.

Record each block's state and zone before changing it. Restore the
original state and verify the exact zone for originally online blocks.
Register cleanup before discovery so it can restore blocks even if the
test is interrupted during selection.

Check notifier setup before exercising injected failures. Keep any
pre-existing notifier module in place and report failures to release
the test's module or restore memory as a KTAP failure.

Register the script as a regular kselftest program and make
run_full_test an alias for the standard runner.

Validation on arm64:

  TAP version 13
  # Selecting up to 4 memory blocks
  1..0 # SKIP unable to select an offline memory block

In a diagnostic run, all eight offlining probes (memory4100 through
memory4107) returned EIO. The test exited with status 4 before running
the notifier and restoration cases.

Reported-by: Annam Sai Manisha <Annam.SaiManisha@arm.com>
Signed-off-by: Rama Krishna Katta <ramakrishna.katta@arm.com>
---
Changes in v2:
- Register cleanup before discovery and record state before offlining.
- Restore and verify the original memory zone as well as online state.
- Cap discovery at eight offlining attempts, allow a two-second kill
  grace period and set the runner timeout to 360 seconds.
- Check notifier setup, preserve pre-existing modules and report cleanup
  failures in the KTAP results.
- Find modprobe through PATH and distinguish offlining timeouts and
  command failures from rejected sysfs writes.
- Stage the KTAP helper for out-of-tree kselftest builds.

 .../testing/selftests/memory-hotplug/Makefile |  10 +-
 .../memory-hotplug/mem-on-off-test.sh         | 531 ++++++++++--------
 .../testing/selftests/memory-hotplug/settings |   1 +
 3 files changed, 304 insertions(+), 238 deletions(-)
 create mode 100644 tools/testing/selftests/memory-hotplug/settings

diff --git a/tools/testing/selftests/memory-hotplug/Makefile b/tools/testing/selftests/memory-hotplug/Makefile
index e0a625e..078cb59 100644
--- a/tools/testing/selftests/memory-hotplug/Makefile
+++ b/tools/testing/selftests/memory-hotplug/Makefile
@@ -1,11 +1,9 @@
 # SPDX-License-Identifier: GPL-2.0
-all:
-
-include ../lib.mk
 
 TEST_PROGS := mem-on-off-test.sh
+TEST_INCLUDES := ../kselftest/ktap_helpers.sh
 
-run_full_test:
-	@/bin/bash ./mem-on-off-test.sh -r 10 && echo "memory-hotplug selftests: [PASS]" || echo "memory-hotplug selftests: [FAIL]"
+include ../lib.mk
 
-clean:
+.PHONY: run_full_test
+run_full_test: run_tests
diff --git a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh b/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh
index 611be86..654a981 100755
--- a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh
+++ b/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh
@@ -1,312 +1,379 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
-SYSFS=
+KSELFTEST_KTAP_HELPERS="$(dirname "$(realpath "$0")")/../kselftest/ktap_helpers.sh"
+source "$KSELFTEST_KTAP_HELPERS" || exit 1
 
-# Kselftest framework requirement - SKIP code is 4.
-ksft_skip=4
+SYSFS=
+MODPROBE=
+NOTIFIER_ERR_INJECT_DIR=
+NOTIFIER_MODULE=memory-notifier-error-inject
+ERR_INJECT_ERRNO=-12
+MAX_BLOCKS=4
+MAX_OFFLINE_ATTEMPTS=8
+
+module_loaded=0
+loading_module=0
+signal_status=0
+injected_action=
+declare -A initial_state initial_zone
+test_memory=()
 
 prerequisite()
 {
-	msg="skip all tests:"
+	if [ "$UID" -ne 0 ]; then
+		ktap_skip_all "must be run as root"
+		exit "$KSFT_SKIP"
+	fi
 
-	if [ $UID != 0 ]; then
-		echo $msg must be run as root >&2
-		exit $ksft_skip
+	SYSFS=$(findmnt -n -f -t sysfs -o TARGET)
+	if [ ! -d "$SYSFS/devices/system/memory" ]; then
+		ktap_skip_all "memory hotplug sysfs is not available"
+		exit "$KSFT_SKIP"
 	fi
+	if ! command -v timeout >/dev/null; then
+		ktap_skip_all "timeout is required"
+		exit "$KSFT_SKIP"
+	fi
+	MODPROBE=$(command -v modprobe)
+}
 
-	SYSFS=`mount -t sysfs | head -1 | awk '{ print $3 }'`
+prepare_error_inject()
+{
+	local debugfs action
 
-	if [ ! -d "$SYSFS" ]; then
-		echo $msg sysfs is not mounted >&2
-		exit $ksft_skip
+	debugfs=$(findmnt -n -f -t debugfs -O rw -o TARGET)
+	if [ ! -d "$debugfs" ]; then
+		ktap_print_msg "writable debugfs is not mounted"
+		return 1
 	fi
 
-	if ! ls $SYSFS/devices/system/memory/memory* > /dev/null 2>&1; then
-		echo $msg memory hotplug is not supported >&2
-		exit $ksft_skip
+	NOTIFIER_ERR_INJECT_DIR=$debugfs/notifier-error-inject/memory
+	if [ -d "$NOTIFIER_ERR_INJECT_DIR" ] ||
+	   [ -d "$SYSFS/module/memory_notifier_error_inject" ]; then
+		ktap_print_msg "$NOTIFIER_MODULE is already present"
+		return 1
 	fi
 
-	if ! grep -q 1 $SYSFS/devices/system/memory/memory*/removable; then
-		echo $msg no hot-pluggable memory >&2
-		exit $ksft_skip
+	if [ -z "$MODPROBE" ]; then
+		ktap_print_msg "modprobe is not available"
+		return 1
 	fi
-}
 
-#
-# list all hot-pluggable memory
-#
-hotpluggable_memory()
-{
-	local state=${1:-.\*}
+	# Defer a signal until the result of modprobe is recorded.
+	loading_module=1
+	if "$MODPROBE" -q --first-time "$NOTIFIER_MODULE" priority=0; then
+		module_loaded=1
+	fi
+	loading_module=0
+	if [ "$signal_status" -ne 0 ]; then
+		exit "$signal_status"
+	fi
+	if [ "$module_loaded" -eq 0 ]; then
+		ktap_print_msg "could not load $NOTIFIER_MODULE"
+		return 1
+	fi
 
-	for memory in $SYSFS/devices/system/memory/memory*; do
-		if grep -q 1 $memory/removable &&
-		   grep -q $state $memory/state; then
-			echo ${memory##/*/memory}
+	for action in MEM_GOING_OFFLINE MEM_GOING_ONLINE; do
+		if [ ! -w "$NOTIFIER_ERR_INJECT_DIR/actions/$action/error" ]; then
+			ktap_print_msg "$action error injection is unavailable"
+			return 1
 		fi
 	done
 }
 
-hotpluggable_offline_memory()
+set_injection()
 {
-	hotpluggable_memory offline
+	local action=$1
+	local error=$2
+
+	# Keep track of the action even if the write fails or is interrupted.
+	injected_action=$action
+	if ! printf '%s\n' "$error" > "$NOTIFIER_ERR_INJECT_DIR/actions/$action/error"; then
+		ktap_print_msg "Could not set $action injection to $error"
+		return 1
+	fi
+	if [ "$error" -eq 0 ]; then
+		injected_action=
+	fi
 }
 
-hotpluggable_online_memory()
+clear_injection()
 {
-	hotpluggable_memory online
+	[ -z "$injected_action" ] || set_injection "$injected_action" 0
 }
 
-memory_is_online()
+memory_state_is()
 {
-	grep -q online $SYSFS/devices/system/memory/memory$1/state
+	grep -qx "$2" "$SYSFS/devices/system/memory/memory$1/state"
 }
 
-memory_is_offline()
+memory_zone_is()
 {
-	grep -q offline $SYSFS/devices/system/memory/memory$1/state
+	grep -Fxq -- "$2" "$SYSFS/devices/system/memory/memory$1/valid_zones"
 }
 
 online_memory()
 {
-	echo online > $SYSFS/devices/system/memory/memory$1/state
+	echo "online_$2" > "$SYSFS/devices/system/memory/memory$1/state"
 }
 
 offline_memory()
 {
-	echo offline > $SYSFS/devices/system/memory/memory$1/state
+	timeout --foreground -k 2s 10s sh -c 'echo offline > "$1"' sh \
+		"$SYSFS/devices/system/memory/memory$1/state"
 }
 
-online_memory_expect_success()
+online_memory_blocks()
 {
-	local memory=$1
+	local type=$1 expected_ret=$2 block actual_ret ret=0
 
-	if ! online_memory $memory; then
-		echo $FUNCNAME $memory: unexpected fail >&2
-		return 1
-	elif ! memory_is_online $memory; then
-		echo $FUNCNAME $memory: unexpected offline >&2
-		return 1
-	fi
-	return 0
+	for block in "${test_memory[@]}"; do
+		if ! memory_state_is "$block" offline; then
+			ktap_print_msg "memory$block must be offline before onlining"
+			ret=1
+			continue
+		fi
+		online_memory "$block" "$type" 2>/dev/null
+		actual_ret=$?
+		if [ "$actual_ret" -ne "$expected_ret" ]; then
+			ktap_print_msg "Onlining memory$block as $type returned $actual_ret," \
+				"expected $expected_ret"
+			ret=1
+		elif [ "$expected_ret" -eq 0 ]; then
+			if ! memory_state_is "$block" online ||
+			   ! memory_zone_is "$block" Movable; then
+				ktap_print_msg "memory$block did not come online in ZONE_MOVABLE"
+				ret=1
+			fi
+		elif ! memory_state_is "$block" offline; then
+			ktap_print_msg "memory$block did not stay offline"
+			ret=1
+		fi
+	done
+	return "$ret"
 }
 
-online_memory_expect_fail()
+offline_memory_blocks()
 {
-	local memory=$1
-
-	if online_memory $memory 2> /dev/null; then
-		echo $FUNCNAME $memory: unexpected success >&2
-		return 1
-	elif ! memory_is_offline $memory; then
-		echo $FUNCNAME $memory: unexpected online >&2
-		return 1
-	fi
-	return 0
+	local expected_ret=$1 block actual_ret ret=0
+	local expected_state=offline
+
+	[ "$expected_ret" -eq 0 ] || expected_state=online
+	for block in "${test_memory[@]}"; do
+		if ! memory_state_is "$block" online; then
+			ktap_print_msg "memory$block must be online before offlining"
+			ret=1
+			continue
+		fi
+		offline_memory "$block" 2>/dev/null
+		actual_ret=$?
+		if [ "$actual_ret" -eq 124 ]; then
+			ktap_print_msg "Offlining memory$block timed out ($actual_ret)"
+			ret=1
+		elif [ "$actual_ret" -ge 128 ]; then
+			ktap_print_msg "Offlining memory$block was interrupted or killed ($actual_ret)"
+			ret=1
+		elif [ "$actual_ret" -ge 125 ]; then
+			ktap_print_msg "Could not run offlining for memory$block ($actual_ret)"
+			ret=1
+		elif [ "$actual_ret" -ne "$expected_ret" ]; then
+			ktap_print_msg "Offlining memory$block returned $actual_ret," \
+				"expected $expected_ret"
+			ret=1
+		elif ! memory_state_is "$block" "$expected_state"; then
+			ktap_print_msg "memory$block should be $expected_state"
+			ret=1
+		fi
+	done
+	return "$ret"
 }
 
-offline_memory_expect_success()
+find_test_memory_blocks()
 {
-	local memory=$1
+	local -a candidates=()
+	local path block state zone target attempts=0
 
-	if ! offline_memory $memory; then
-		echo $FUNCNAME $memory: unexpected fail >&2
-		return 1
-	elif ! memory_is_offline $memory; then
-		echo $FUNCNAME $memory: unexpected offline >&2
-		return 1
-	fi
+	for path in "$SYSFS"/devices/system/memory/memory[0-9]*; do
+		block=${path##*/memory}
+		[[ "$block" =~ ^[0-9]+$ ]] && [ -r "$path/valid_zones" ] || continue
+		candidates+=("$path")
+	done
+	target=$(((${#candidates[@]} + 1) / 2))
+	[ "$target" -le "$MAX_BLOCKS" ] || target=$MAX_BLOCKS
+	ktap_print_msg "Selecting up to $target memory blocks"
+
+	for path in "${candidates[@]}"; do
+		[ "${#test_memory[@]}" -lt "$target" ] || break
+		read -r state < "$path/state" || continue
+		[ "$state" = offline ] || continue
+		block=${path##*/memory}
+		initial_state[$block]=offline
+		test_memory+=("$block")
+	done
+
+	for path in "${candidates[@]}"; do
+		[ "${#test_memory[@]}" -lt "$target" ] || break
+		[ "$attempts" -lt "$MAX_OFFLINE_ATTEMPTS" ] || break
+		read -r state < "$path/state" || continue
+		[ "$state" = online ] || continue
+		IFS= read -r zone < "$path/valid_zones" || continue
+		case "$zone" in
+		DMA|DMA32|Normal|Movable) ;;
+		*) continue ;;
+		esac
+		block=${path##*/memory}
+		[ -z "${initial_state[$block]}" ] || continue
+		# The write can change state even if the command reports failure.
+		initial_zone[$block]=$zone
+		initial_state[$block]=online
+		attempts=$((attempts + 1))
+		if offline_memory "$block" 2>/dev/null &&
+		   memory_state_is "$block" offline; then
+			test_memory+=("$block")
+		elif memory_state_is "$block" online &&
+		     memory_zone_is "$block" "$zone"; then
+			unset 'initial_state[$block]' 'initial_zone[$block]'
+		else
+			ktap_print_msg "Unexpected state or zone after offlining memory$block"
+			return 1
+		fi
+	done
 	return 0
 }
 
-offline_memory_expect_fail()
+restore_memory_block()
 {
-	local memory=$1
+	local block=$1 type=kernel zone=${initial_zone[$1]}
 
-	if offline_memory $memory 2> /dev/null; then
-		echo $FUNCNAME $memory: unexpected success >&2
-		return 1
-	elif ! memory_is_online $memory; then
-		echo $FUNCNAME $memory: unexpected offline >&2
-		return 1
+	if [ "${initial_state[$block]}" = offline ]; then
+		memory_state_is "$block" offline ||
+			offline_memory "$block" || return 1
+		memory_state_is "$block" offline
+		return
 	fi
-	return 0
-}
 
-online_all_offline_memory()
-{
-	for memory in `hotpluggable_offline_memory`; do
-		if ! online_memory_expect_success $memory; then
-			retval=1
-		fi
-	done
+	if memory_state_is "$block" online; then
+		memory_zone_is "$block" "$zone" && return 0
+		offline_memory "$block" || return 1
+	fi
+	memory_state_is "$block" offline || return 1
+	# online_kernel selects a kernel zone; verify the exact original zone.
+	[ "$zone" != Movable ] || type=movable
+	online_memory "$block" "$type" || return 1
+	memory_state_is "$block" online && memory_zone_is "$block" "$zone"
 }
 
-error=-12
-priority=0
-# Run with default of ratio=2 for Kselftest run
-ratio=2
-retval=0
-
-while getopts e:hp:r: opt; do
-	case $opt in
-	e)
-		error=$OPTARG
-		;;
-	h)
-		echo "Usage $0 [ -e errno ] [ -p notifier-priority ] [ -r percent-of-memory-to-offline ]"
-		exit
-		;;
-	p)
-		priority=$OPTARG
-		;;
-	r)
-		ratio=$OPTARG
-		if [ "$ratio" -gt 100 ] || [ "$ratio" -lt 0 ]; then
-			echo "The percentage should be an integer within 0~100 range"
-			exit 1
-		fi
-		;;
-	esac
-done
-
-if ! [ "$error" -ge -4095 -a "$error" -lt 0 ]; then
-	echo "error code must be -4095 <= errno < 0" >&2
-	exit 1
-fi
-
-prerequisite
-
-echo "Test scope: $ratio% hotplug memory"
-
-#
-# Online all hot-pluggable memory
-#
-hotpluggable_num=`hotpluggable_offline_memory | wc -l`
-echo -e "\t online all hot-pluggable memory in offline state:"
-if [ "$hotpluggable_num" -gt 0 ]; then
-	for memory in `hotpluggable_offline_memory`; do
-		echo "offline->online memory$memory"
-		if ! online_memory_expect_success $memory; then
-			retval=1
-		fi
-	done
-else
-	echo -e "\t\t SKIPPED - no hot-pluggable memory in offline state"
-fi
+cleanup()
+{
+	local block ret=0
 
-#
-# Offline $ratio percent of hot-pluggable memory
-#
-hotpluggable_num=`hotpluggable_online_memory | wc -l`
-target=`echo "a=$hotpluggable_num*$ratio; if ( a%100 ) a/100+1 else a/100" | bc`
-echo -e "\t offline $ratio% hot-pluggable memory in online state"
-echo -e "\t trying to offline $target out of $hotpluggable_num memory block(s):"
-for memory in `hotpluggable_online_memory`; do
-	if [ "$target" -gt 0 ]; then
-		echo "online->offline memory$memory"
-		if offline_memory_expect_success $memory &>/dev/null; then
-			target=$(($target - 1))
-			echo "-> Success"
+	if [ "$module_loaded" -eq 1 ]; then
+		clear_injection || ret=1
+		if "$MODPROBE" -q -r "$NOTIFIER_MODULE"; then
+			module_loaded=0
+			injected_action=
 		else
-			echo "-> Failure"
+			ktap_print_msg "Could not unload $NOTIFIER_MODULE"
+			ret=1
 		fi
 	fi
-done
-if [ "$target" -gt 0 ]; then
-	retval=1
-	echo -e "\t\t FAILED - unable to offline some memory blocks, device busy?"
-fi
-
-#
-# Online all hot-pluggable memory again
-#
-hotpluggable_num=`hotpluggable_offline_memory | wc -l`
-echo -e "\t online all hot-pluggable memory in offline state:"
-if [ "$hotpluggable_num" -gt 0 ]; then
-	for memory in `hotpluggable_offline_memory`; do
-		echo "offline->online memory$memory"
-		if ! online_memory_expect_success $memory; then
-			retval=1
+	for block in "${!initial_state[@]}"; do
+		if restore_memory_block "$block"; then
+			unset 'initial_state[$block]' 'initial_zone[$block]'
+		else
+			ktap_print_msg "Could not restore memory$block to" \
+				"${initial_state[$block]} ${initial_zone[$block]}"
+			ret=1
 		fi
 	done
-else
-	echo -e "\t\t SKIPPED - no hot-pluggable memory in offline state"
-fi
-
-#
-# Test with memory notifier error injection
-#
-
-DEBUGFS=`mount -t debugfs | head -1 | awk '{ print $3 }'`
-NOTIFIER_ERR_INJECT_DIR=$DEBUGFS/notifier-error-inject/memory
+	return "$ret"
+}
 
-prerequisite_extra()
+cleanup_on_exit()
 {
-	msg="skip extra tests:"
+	local status=$?
 
-	/sbin/modprobe -q -r memory-notifier-error-inject
-	/sbin/modprobe -q memory-notifier-error-inject priority=$priority
+	trap - EXIT
+	trap ':' HUP INT TERM
+	cleanup || status=1
+	exit "$status"
+}
 
-	if [ ! -d "$DEBUGFS" ]; then
-		echo $msg debugfs is not mounted >&2
-		exit $retval
+handle_signal()
+{
+	signal_status=$1
+	if [ "$loading_module" -eq 0 ]; then
+		exit "$signal_status"
 	fi
+}
 
-	if [ ! -d $NOTIFIER_ERR_INJECT_DIR ]; then
-		echo $msg memory-notifier-error-inject module is not available >&2
-		exit $retval
-	fi
+test_offline_injection()
+{
+	online_memory_blocks movable 0 &&
+		set_injection MEM_GOING_OFFLINE "$ERR_INJECT_ERRNO" &&
+		offline_memory_blocks 1
 }
 
-echo -e "\t Test with memory notifier error injection"
-prerequisite_extra
+offline_after_injection()
+{
+	clear_injection && offline_memory_blocks 0
+}
 
-#
-# Offline $ratio percent of hot-pluggable memory
-#
-echo 0 > $NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_OFFLINE/error
-for memory in `hotpluggable_online_memory`; do
-	if [ $((RANDOM % 100)) -lt $ratio ]; then
-		offline_memory_expect_success $memory &>/dev/null
-	fi
-done
-
-#
-# Test memory hot-add error handling (offline => online)
-#
-echo $error > $NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_ONLINE/error
-for memory in `hotpluggable_offline_memory`; do
-	if ! online_memory_expect_fail $memory; then
-		retval=1
-	fi
-done
-
-#
-# Online all hot-pluggable memory
-#
-echo 0 > $NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_ONLINE/error
-online_all_offline_memory
-
-#
-# Test memory hot-remove error handling (online => offline)
-#
-echo $error > $NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_OFFLINE/error
-for memory in `hotpluggable_online_memory`; do
-	if [ $((RANDOM % 100)) -lt $ratio ]; then
-		if ! offline_memory_expect_fail $memory; then
-			retval=1
+run_notifier_tests()
+{
+	local offline_test="Offline memory after error injection"
+	local kernel_test="Reject onlining to a kernel zone"
+	local movable_test="Reject onlining to ZONE_MOVABLE"
+
+	ktap_test_result "Reject offlining with error injection" \
+		test_offline_injection
+	if offline_after_injection; then
+		ktap_test_pass "$offline_test"
+		if set_injection MEM_GOING_ONLINE "$ERR_INJECT_ERRNO"; then
+			ktap_test_result "$kernel_test" online_memory_blocks kernel 1
+			ktap_test_result "$movable_test" online_memory_blocks movable 1
+		else
+			ktap_test_fail "$kernel_test (could not enable error injection)"
+			ktap_test_skip "$movable_test"
 		fi
+	else
+		ktap_test_fail "$offline_test"
+		ktap_test_skip "$kernel_test"
+		ktap_test_skip "$movable_test"
 	fi
-done
+}
 
-echo 0 > $NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_OFFLINE/error
-/sbin/modprobe -q -r memory-notifier-error-inject
+ktap_print_header
+prerequisite
+trap cleanup_on_exit EXIT
+trap 'handle_signal 129' HUP
+trap 'handle_signal 130' INT
+trap 'handle_signal 143' TERM
+
+if ! find_test_memory_blocks; then
+	ktap_set_plan 2
+	ktap_test_fail "Select memory blocks"
+elif [ "${#test_memory[@]}" -eq 0 ]; then
+	ktap_skip_all "unable to select an offline memory block"
+	exit "$KSFT_SKIP"
+else
+	if prepare_error_inject; then
+		notifier_tests=1
+		ktap_set_plan 7
+	else
+		notifier_tests=0
+		ktap_set_plan 3
+	fi
 
-#
-# Restore memory before exit
-#
-online_all_offline_memory
+	ktap_print_msg "Test scope: ${#test_memory[@]} memory block(s)"
+	ktap_test_result "Online memory to ZONE_MOVABLE" \
+		online_memory_blocks movable 0
+	ktap_test_result "Offline memory" offline_memory_blocks 0
+	if [ "$notifier_tests" -eq 1 ]; then
+		run_notifier_tests
+	fi
+fi
 
-exit $retval
+ktap_test_result "Restore memory state and release notifier" cleanup
+ktap_finished
diff --git a/tools/testing/selftests/memory-hotplug/settings b/tools/testing/selftests/memory-hotplug/settings
new file mode 100644
index 0000000..eef5338
--- /dev/null
+++ b/tools/testing/selftests/memory-hotplug/settings
@@ -0,0 +1 @@
+timeout=360
-- 
2.56.1


